import 'consciousness_level.dart';
import 'patient_vitals.dart';
import 'triage_severity.dart';

/// Deterministic clinical safety floor applied on top of any AI output.
///
/// These rules may escalate a proposed severity but never downgrade it.
class TriageRules {
  const TriageRules._();

  /// Returns the highest-priority severity justified by [vitals].
  static TriageSeverity enforce({
    required PatientVitals vitals,
    required TriageSeverity proposed,
  }) {
    if (isImmediate(vitals)) {
      return TriageSeverity.redImmediate;
    }
    return proposed;
  }

  /// RED_IMMEDIATE triggers from the PRD protocol: respiratory rate > 30,
  /// absent pulse (modeled as a heart rate of zero) or unconsciousness.
  static bool isImmediate(PatientVitals vitals) {
    return vitals.respiratoryRate > 30 ||
        vitals.heartRateBpm <= 0 ||
        vitals.consciousness == ConsciousnessLevel.unresponsive;
  }

  static String describe(PatientVitals vitals) {
    final flags = <String>[];
    if (vitals.respiratoryRate > 30) flags.add('respiratory_rate_gt_30');
    if (vitals.heartRateBpm <= 0) flags.add('no_radial_pulse');
    if (vitals.consciousness == ConsciousnessLevel.unresponsive) {
      flags.add('unconscious');
    }
    return flags.isEmpty ? 'no_immediate_flags' : flags.join(',');
  }
}
