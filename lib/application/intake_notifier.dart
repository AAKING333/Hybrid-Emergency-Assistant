import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

import '../domain/consciousness_level.dart';

part 'intake_notifier.freezed.dart';

/// Form state for the triage intake screen.
///
/// Keeping the vital inputs in Riverpod makes every control observable by the
/// UI layer and by widget tests, instead of hiding them in widget fields.
@freezed
sealed class IntakeState with _$IntakeState {
  const factory IntakeState({
    required String patientId,
    @Default(80) int heartRate,
    @Default(16) int respiratoryRate,
    @Default(120) int systolicBp,
    @Default(ConsciousnessLevel.alert)
    ConsciousnessLevel consciousness,
    @Default('') String symptomDescription,
    @Default(false) bool voiceEnabled,
  }) = _IntakeState;
}

final intakeNotifierProvider =
    NotifierProvider<IntakeNotifier, IntakeState>(IntakeNotifier.new);

class IntakeNotifier extends Notifier<IntakeState> {
  @override
  IntakeState build() => IntakeState(patientId: const Uuid().v4());

  void setHeartRate(int value) =>
      state = state.copyWith(heartRate: value.clamp(0, 220));

  void setRespiratoryRate(int value) =>
      state = state.copyWith(respiratoryRate: value.clamp(0, 60));

  void setSystolicBp(int value) =>
      state = state.copyWith(systolicBp: value.clamp(0, 250));

  void setConsciousness(ConsciousnessLevel value) =>
      state = state.copyWith(consciousness: value);

  void setSymptomDescription(String value) =>
      state = state.copyWith(symptomDescription: value);

  void setVoiceEnabled(bool value) =>
      state = state.copyWith(voiceEnabled: value);
}
