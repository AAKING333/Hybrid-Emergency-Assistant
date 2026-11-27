import 'patient_vitals.dart';
import 'triage_report.dart';

/// Notified whenever the online engine asks the host to execute a tool.
typedef ToolCallCallback = void Function(String toolName);

/// Common triage engine contract shared by the online and offline engines.
abstract class TriageEngine {
  Future<TriageReport> evaluateTriageIntake({
    required PatientVitals vitals,
    String? symptomDescription,
    String? patientId,
    DateTime? timestamp,
    double? latitude,
    double? longitude,
    ToolCallCallback? onToolCall,
  });
}
