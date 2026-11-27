import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rescue_agent/application/intake_notifier.dart';
import 'package:rescue_agent/domain/consciousness_level.dart';
import 'package:rescue_agent/presentation/screens/intake_screen.dart';
import 'package:rescue_agent/presentation/theme/app_theme.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('vital controls and symptom input update Riverpod state',
      (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.dark(),
          home: const Scaffold(body: IntakeScreen()),
        ),
      ),
    );

    final initial = container.read(intakeNotifierProvider);
    expect(initial.heartRate, 80);
    expect(initial.patientId, isNotEmpty);

    final increment = find.byKey(const Key('heart-rate-increment'));
    await tester.ensureVisible(increment);
    await tester.tap(increment);
    await tester.pump();
    expect(container.read(intakeNotifierProvider).heartRate, 81);

    final decrement = find.byKey(const Key('respiratory-rate-decrement'));
    await tester.ensureVisible(decrement);
    await tester.tap(decrement);
    await tester.pump();
    expect(container.read(intakeNotifierProvider).respiratoryRate, 15);

    final bpIncrement = find.byKey(const Key('systolic-bp-increment'));
    await tester.ensureVisible(bpIncrement);
    await tester.tap(bpIncrement);
    await tester.pump();
    expect(container.read(intakeNotifierProvider).systolicBp, 121);

    final verboseChip = find.text('VERBOSE');
    await tester.ensureVisible(verboseChip);
    await tester.tap(verboseChip);
    await tester.pump();
    expect(
      container.read(intakeNotifierProvider).consciousness,
      ConsciousnessLevel.verbal,
    );

    final symptomField = find.byKey(const Key('symptom-description'));
    await tester.ensureVisible(symptomField);
    await tester.enterText(symptomField, 'Chest pain and shallow breathing.');
    await tester.pump();
    expect(
      container.read(intakeNotifierProvider).symptomDescription,
      'Chest pain and shallow breathing.',
    );

    final voiceToggle = find.byTooltip('Enable voice input');
    await tester.ensureVisible(voiceToggle);
    await tester.tap(voiceToggle);
    await tester.pump();
    expect(container.read(intakeNotifierProvider).voiceEnabled, isTrue);
  });
}
