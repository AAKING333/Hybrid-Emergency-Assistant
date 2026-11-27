import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:rescue_agent/domain/consciousness_level.dart';
import 'package:rescue_agent/domain/patient_vitals.dart';
import 'package:rescue_agent/domain/triage_report.dart';
import 'package:rescue_agent/domain/triage_severity.dart';
import 'package:rescue_agent/infrastructure/gemini_triage_client.dart';
import 'package:rescue_agent/infrastructure/gemini_triage_service.dart';

class FakeGeminiClient implements GeminiTriageClient {
  FakeGeminiClient(this._responses);

  final List<GenerateContentResponse> _responses;
  final List<Iterable<Content>> prompts = <Iterable<Content>>[];
  int _next = 0;

  @override
  Future<GenerateContentResponse> generateContent(
    Iterable<Content> prompt, {
    List<Tool>? tools,
  }) async {
    prompts.add(prompt);
    if (_next >= _responses.length) {
      throw StateError('FakeGeminiClient ran out of responses');
    }
    return _responses[_next++];
  }
}

GenerateContentResponse jsonResponse(String json) {
  return GenerateContentResponse([
    Candidate(Content.text(json), null, null, FinishReason.stop, null),
  ], null);
}

GenerateContentResponse functionCallResponse(List<FunctionCall> calls) {
  return GenerateContentResponse([
    Candidate(Content.model(calls), null, null, FinishReason.stop, null),
  ], null);
}

String samplePayload({
  String severity = 'YELLOW_DELAYED',
  String consciousness = 'alert',
  int respiratoryRate = 18,
}) {
  return jsonEncode(<String, Object?>{
    'patientId': 'model-patient',
    'timestamp': '2020-01-01T00:00:00.000Z',
    'vitals': <String, Object?>{
      'heartRateBpm': 88,
      'respiratoryRate': respiratoryRate,
      'systolicBp': 118,
      'consciousness': consciousness,
    },
    'severity': severity,
    'symptomDescription': 'Model supplied description.',
    'latitude': 0.0,
    'longitude': 0.0,
    'actionSteps': <String>['Cool the burn under running water.'],
  });
}

void main() {
  final stableVitals = PatientVitals(
    heartRateBpm: 88,
    respiratoryRate: 18,
    systolicBp: 118,
    consciousness: ConsciousnessLevel.alert,
  );

  group('GeminiTriageService', () {
    test('declares the three required tool functions', () {
      final declarations = GeminiTriageService.triageTools.single
          .functionDeclarations!
          .map((declaration) => declaration.name)
          .toSet();

      expect(declarations, <String>{
        'assess_vitals',
        'classify_priority',
        'generate_action_steps',
      });
    });

    test('parses a mocked Gemini JSON response into a TriageReport', () async {
      final client = FakeGeminiClient([jsonResponse(samplePayload())]);
      final service = GeminiTriageService(client);
      final timestamp = DateTime.utc(2026, 11, 27, 14, 30);

      final report = await service.evaluateTriageIntake(
        vitals: stableVitals,
        symptomDescription: 'Second degree burn on hand.',
        patientId: 'patient-123',
        timestamp: timestamp,
        latitude: 31.5204,
        longitude: 74.3587,
      );

      expect(report, isA<TriageReport>());
      expect(report.patientId, 'patient-123');
      expect(report.timestamp, timestamp);
      expect(report.vitals, stableVitals);
      expect(report.severity, TriageSeverity.yellowDelayed);
      expect(report.symptomDescription, 'Second degree burn on hand.');
      expect(report.latitude, 31.5204);
      expect(report.longitude, 74.3587);
      expect(report.actionSteps, <String>['Cool the burn under running water.']);
      expect(client.prompts, hasLength(1));
    });

    test('executes function calls before parsing the final JSON', () async {
      final toolCalls = <String>[];
      final client = FakeGeminiClient([
        functionCallResponse([
          FunctionCall('assess_vitals', <String, Object?>{
            'pulse': 88,
            'breathing_rate': 18,
            'consciousness': 'alert',
          }),
          FunctionCall('classify_priority', <String, Object?>{
            'category': 'GREEN_MINOR',
            'reasoning': 'Stable vitals.',
          }),
          FunctionCall('generate_action_steps', <String, Object?>{
            'condition': 'minor burn',
          }),
        ]),
        jsonResponse(samplePayload(severity: 'GREEN_MINOR')),
      ]);
      final service = GeminiTriageService(client);

      final report = await service.evaluateTriageIntake(
        vitals: stableVitals,
        symptomDescription: 'Minor burn.',
        onToolCall: toolCalls.add,
      );

      expect(toolCalls, <String>[
        'assess_vitals',
        'classify_priority',
        'generate_action_steps',
      ]);
      expect(client.prompts, hasLength(2));
      expect(report.severity, TriageSeverity.greenMinor);

      final followUp = client.prompts.last.toList();
      expect(
        followUp.last.parts.whereType<FunctionResponse>().map((p) => p.name),
        containsAll(<String>[
          'assess_vitals',
          'classify_priority',
          'generate_action_steps',
        ]),
      );
    });

    test('forces RED_IMMEDIATE for respiratory rate above 30', () async {
      final client = FakeGeminiClient([
        jsonResponse(samplePayload(
          severity: 'GREEN_MINOR',
          respiratoryRate: 34,
        )),
      ]);
      final service = GeminiTriageService(client);
      final vitals = PatientVitals(
        heartRateBpm: 120,
        respiratoryRate: 34,
        systolicBp: 90,
        consciousness: ConsciousnessLevel.alert,
      );

      final report = await service.evaluateTriageIntake(
        vitals: vitals,
        symptomDescription: 'Difficulty breathing.',
      );

      expect(report.severity, TriageSeverity.redImmediate);
      expect(report.vitals.respiratoryRate, 34);
    });

    test('forces RED_IMMEDIATE for unresponsive consciousness', () async {
      final client = FakeGeminiClient([
        jsonResponse(samplePayload(
          severity: 'YELLOW_DELAYED',
          consciousness: 'unresponsive',
        )),
      ]);
      final service = GeminiTriageService(client);
      final vitals = PatientVitals(
        heartRateBpm: 70,
        respiratoryRate: 16,
        systolicBp: 100,
        consciousness: ConsciousnessLevel.unresponsive,
      );

      final report = await service.evaluateTriageIntake(
        vitals: vitals,
        symptomDescription: 'Found unresponsive.',
      );

      expect(report.severity, TriageSeverity.redImmediate);
    });

    test('accepts fenced JSON and rejects invalid payloads', () async {
      final fenced = '```json\n${samplePayload()}\n```';
      final fencedClient = FakeGeminiClient([jsonResponse(fenced)]);
      final report = await GeminiTriageService(fencedClient)
          .evaluateTriageIntake(vitals: stableVitals);
      expect(report.severity, TriageSeverity.yellowDelayed);

      final invalidClient = FakeGeminiClient([
        jsonResponse('not-json'),
      ]);
      expect(
        () => GeminiTriageService(invalidClient).evaluateTriageIntake(
          vitals: stableVitals,
        ),
        throwsFormatException,
      );
    });
  });
}
