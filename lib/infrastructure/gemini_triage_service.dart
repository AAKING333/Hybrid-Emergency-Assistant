import 'dart:convert';

import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:uuid/uuid.dart';

import '../domain/patient_vitals.dart';
import '../domain/triage_engine.dart';
import '../domain/triage_report.dart';
import '../domain/triage_rules.dart';
import '../domain/triage_severity.dart';
import 'gemini_triage_client.dart';

/// Online triage engine backed by Google Gemini Flash with tool calling.
class GeminiTriageService implements TriageEngine {
  GeminiTriageService(this._client);

  static const String defaultModel = 'gemini-2.0-flash';
  static const String fallbackModel = 'gemini-1.5-flash';
  static const int maxToolRounds = 3;

  final GeminiTriageClient _client;

  /// Builds the production service from a `--dart-define=GEMINI_API_KEY=...` value.
  factory GeminiTriageService.create({String model = defaultModel}) {
    const apiKey = String.fromEnvironment('GEMINI_API_KEY');
    if (apiKey.isEmpty) {
      throw StateError(
        'GEMINI_API_KEY is not set. Pass --dart-define=GEMINI_API_KEY=<key>.',
      );
    }

    final generativeModel = GenerativeModel(
      model: model,
      apiKey: apiKey,
      systemInstruction: Content.system(_systemInstruction),
      generationConfig: GenerationConfig(
        temperature: 0.2,
        responseMimeType: 'application/json',
      ),
      tools: triageTools,
      toolConfig: ToolConfig(
        functionCallingConfig: FunctionCallingConfig(
          mode: FunctionCallingMode.auto,
        ),
      ),
    );

    return GeminiTriageService(GeminiSdkClient(generativeModel));
  }

  /// Tool declarations exposed to Gemini.
  static final List<Tool> triageTools = [
    Tool(
      functionDeclarations: [
        FunctionDeclaration(
          'assess_vitals',
          'Check pulse, breathing rate and consciousness for immediate life threats.',
          Schema.object(
            properties: <String, Schema>{
              'pulse': Schema.integer(description: 'Heart rate in BPM'),
              'breathing_rate': Schema.integer(
                description: 'Breaths per minute',
              ),
              'consciousness': Schema.enumString(
                enumValues: <String>['alert', 'verbal', 'pain', 'unresponsive'],
                description: 'AVPU consciousness level',
              ),
            },
            requiredProperties: <String>[
              'pulse',
              'breathing_rate',
              'consciousness',
            ],
          ),
        ),
        FunctionDeclaration(
          'classify_priority',
          'Assign a triage priority with a short clinical justification.',
          Schema.object(
            properties: <String, Schema>{
              'category': Schema.enumString(
                enumValues: <String>[
                  'RED_IMMEDIATE',
                  'YELLOW_DELAYED',
                  'GREEN_MINOR',
                  'BLACK_DECEASED',
                ],
                description: 'Triage severity code',
              ),
              'reasoning': Schema.string(
                description: 'Brief reason for the chosen priority',
              ),
            },
            requiredProperties: <String>['category', 'reasoning'],
          ),
        ),
        FunctionDeclaration(
          'generate_action_steps',
          'Return ordered first-aid steps for the identified condition.',
          Schema.object(
            properties: <String, Schema>{
              'condition': Schema.string(
                description: 'Condition or injury to handle',
              ),
            },
            requiredProperties: <String>['condition'],
          ),
        ),
      ],
    ),
  ];

  static const String _systemInstruction = '''
You are RescueAgent, an emergency triage assistant. Triage the intake using
the supplied tools, then respond with ONLY a JSON object (no markdown fences).

Required JSON shape:
{
  "patientId": "string",
  "timestamp": "ISO-8601 UTC string",
  "vitals": {
    "heartRateBpm": int,
    "respiratoryRate": int,
    "systolicBp": int or null,
    "consciousness": "alert|verbal|pain|unresponsive"
  },
  "severity": "RED_IMMEDIATE|YELLOW_DELAYED|GREEN_MINOR|BLACK_DECEASED",
  "symptomDescription": "string",
  "latitude": number or null,
  "longitude": number or null,
  "actionSteps": ["short imperative step", ...]
}

Clinical floor: respiratory rate > 30, absent pulse or unresponsive
consciousness is always RED_IMMEDIATE. Never downgrade those cases.
Keep steps short and actionable. Do not diagnose beyond the supplied data.
''';

  @override
  Future<TriageReport> evaluateTriageIntake({
    required PatientVitals vitals,
    String? symptomDescription,
    String? patientId,
    DateTime? timestamp,
    double? latitude,
    double? longitude,
    ToolCallCallback? onToolCall,
  }) async {
    final effectivePatientId = patientId ?? const Uuid().v4();
    final effectiveTimestamp = timestamp ?? DateTime.now().toUtc();
    final effectiveSymptoms = symptomDescription ?? '';

    final prompt = <Content>[
      Content.text(
        'Triage this intake:\n${jsonEncode(<String, Object?>{
          'patientId': effectivePatientId,
          'timestamp': effectiveTimestamp.toIso8601String(),
          'vitals': vitals.toJson(),
          'symptomDescription': effectiveSymptoms,
          'latitude': latitude,
          'longitude': longitude,
        })}',
      ),
    ];

    var response = await _client.generateContent(prompt, tools: triageTools);

    for (var round = 0; round < maxToolRounds; round++) {
      final calls = response.candidates.isEmpty
          ? <FunctionCall>[]
          : response.candidates.first.content.parts.whereType<FunctionCall>();
      if (calls.isEmpty) break;

      final toolResponses = <FunctionResponse>[];
      for (final call in calls) {
        onToolCall?.call(call.name);
        toolResponses.add(
          FunctionResponse(
            call.name,
            _executeTool(call, vitals, effectiveSymptoms),
          ),
        );
      }

      prompt
        ..add(Content.model(response.candidates.first.content.parts))
        ..add(Content.functionResponses(toolResponses));
      response = await _client.generateContent(prompt, tools: triageTools);
    }

    final text = response.text;
    if (text == null || text.trim().isEmpty) {
      throw const FormatException('Gemini returned an empty triage response.');
    }

    final decoded = jsonDecode(_unwrapJson(text));
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Gemini triage response must be a JSON object.');
    }

    final report = TriageReport.fromJson(decoded);
    final enforcedSeverity = TriageRules.enforce(
      vitals: vitals,
      proposed: report.severity,
    );

    return report.copyWith(
      patientId: effectivePatientId,
      timestamp: effectiveTimestamp,
      vitals: vitals,
      symptomDescription: effectiveSymptoms,
      severity: enforcedSeverity,
      latitude: latitude,
      longitude: longitude,
    );
  }

  static String _unwrapJson(String raw) {
    final trimmed = raw.trim();
    if (!trimmed.startsWith('```')) return trimmed;
    final lines = trimmed.split('\n');
    final body = lines.skip(1).take(lines.length - 2).join('\n');
    return body.trim();
  }

  static Map<String, Object?> _executeTool(
    FunctionCall call,
    PatientVitals vitals,
    String symptomDescription,
  ) {
    switch (call.name) {
      case 'assess_vitals':
        final pulse = (call.args['pulse'] as num?)?.toInt() ?? vitals.heartRateBpm;
        final breathing =
            (call.args['breathing_rate'] as num?)?.toInt() ??
            vitals.respiratoryRate;
        final consciousness =
            call.args['consciousness'] as String? ?? vitals.consciousness.name;
        final immediate =
            breathing > 30 || pulse <= 0 || consciousness == 'unresponsive';
        return <String, Object?>{
          'status': immediate ? 'IMMEDIATE' : 'STABLE',
          'pulse': pulse,
          'breathing_rate': breathing,
          'consciousness': consciousness,
        };

      case 'classify_priority':
        final code = call.args['category'] as String? ?? '';
        final proposed = severityFromCode(code);
        final enforced = TriageRules.enforce(vitals: vitals, proposed: proposed);
        return <String, Object?>{
          'category': enforced.code,
          'reasoning': call.args['reasoning'] ?? TriageRules.describe(vitals),
        };

      case 'generate_action_steps':
        final condition = call.args['condition'] as String? ?? symptomDescription;
        return <String, Object?>{
          'condition': condition,
          'steps': _actionStepsFor(condition),
        };

      default:
        return <String, Object?>{'error': 'unknown_tool: ${call.name}'};
    }
  }

  static List<String> _actionStepsFor(String condition) {
    final key = condition.toLowerCase();
    if (key.contains('bleed')) {
      return const <String>[
        'Apply direct firm pressure with a clean cloth.',
        'Add more cloth if blood soaks through; do not remove the first layer.',
        'Elevate the limb if possible and keep the patient still.',
      ];
    }
    if (key.contains('burn')) {
      return const <String>[
        'Remove from the heat source and remove hot jewelry.',
        'Cool the burn under cool running water for 20 minutes.',
        'Cover loosely with a clean non-stick dressing.',
      ];
    }
    if (key.contains('fracture') || key.contains('break')) {
      return const <String>[
        'Keep the patient still and support the injured limb.',
        'Immobilize the joint above and below the injury.',
        'Do not attempt to realign the bone.',
      ];
    }
    if (key.contains('cardiac') || key.contains('not breathing')) {
      return const <String>[
        'Check breathing and pulse for no more than 10 seconds.',
        'Start chest compressions at 100-120 per minute.',
        'Send someone for an AED and follow its prompts.',
      ];
    }
    return const <String>[
      'Ensure scene safety and check responsiveness.',
      'Call emergency services and report exact location.',
      'Monitor breathing and pulse while help is on the way.',
    ];
  }
}
