import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rescue_agent/application/triage_notifier.dart';
import 'package:rescue_agent/domain/consciousness_level.dart';
import 'package:rescue_agent/domain/patient_vitals.dart';
import 'package:rescue_agent/domain/triage_engine.dart';
import 'package:rescue_agent/domain/triage_report.dart';
import 'package:rescue_agent/domain/triage_severity.dart';
import 'package:rescue_agent/presentation/screens/result_screen.dart';
import 'package:rescue_agent/presentation/theme/app_theme.dart';
import 'package:rescue_agent/presentation/widgets/triage_status_badge.dart';

class StubTriageEngine implements TriageEngine {
  const StubTriageEngine(this.severity);

  final TriageSeverity severity;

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
    return TriageReport(
      patientId: patientId ?? 'patient-1',
      timestamp: timestamp ?? DateTime.utc(2026, 11, 27, 12),
      vitals: vitals,
      severity: severity,
      symptomDescription: symptomDescription ?? 'Field triage sample.',
      latitude: latitude,
      longitude: longitude,
      actionSteps: const <String>['Apply direct pressure.'],
    );
  }
}

void main() {
  final vitals = PatientVitals(
    heartRateBpm: 118,
    respiratoryRate: 22,
    consciousness: ConsciousnessLevel.alert,
  );

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<ProviderContainer> pumpResult(
    WidgetTester tester,
    TriageSeverity severity,
  ) async {
    final container = ProviderContainer(
      overrides: [
        triageEngineProvider.overrideWithValue(StubTriageEngine(severity)),
      ],
    );
    await container
        .read(triageNotifierProvider.notifier)
        .evaluateIntake(vitals: vitals);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.dark(),
          home: const Scaffold(body: ResultScreen()),
        ),
      ),
    );
    await tester.pump();
    return container;
  }

  Color badgeColor(WidgetTester tester) {
    final badge = tester.widget<Container>(
      find.byKey(const Key('triage-status-badge')),
    );
    return (badge.decoration! as BoxDecoration).color!;
  }

  testWidgets('P1 RED IMMEDIATE renders the red severity badge',
      (tester) async {
    final container = await pumpResult(tester, TriageSeverity.redImmediate);
    addTearDown(container.dispose);

    expect(find.byType(TriageStatusBadge), findsOneWidget);
    expect(find.text('P1 - RED IMMEDIATE'), findsOneWidget);
    expect(badgeColor(tester), AppColors.redImmediate);
    expect(find.text('Apply direct pressure.'), findsOneWidget);
    expect(find.byKey(const Key('broadcast-distress')), findsOneWidget);
  });

  testWidgets('P3 GREEN MINOR renders the green severity badge',
      (tester) async {
    final container = await pumpResult(tester, TriageSeverity.greenMinor);
    addTearDown(container.dispose);

    expect(find.text('P3 - GREEN MINOR'), findsOneWidget);
    expect(badgeColor(tester), AppColors.greenMinor);
  });
}
