import 'package:isar_community/isar.dart';

import '../domain/triage_report.dart';
import 'stored_report.dart';

/// Offline persistence layer for emergency triage reports.
class LocalStorageService {
  LocalStorageService(this._isar);

  final Isar _isar;

  /// Opens (or creates) the local triage database in [directory].
  static Future<LocalStorageService> open({required String directory}) async {
    final isar = await Isar.open(
      [StoredReportSchema],
      directory: directory,
      name: 'rescueagent',
    );
    return LocalStorageService(isar);
  }

  /// Persists [report] and returns its local Isar id.
  Future<int> saveReport(TriageReport report) {
    return _isar.writeTxn(() async {
      final id = await _isar.storedReports.put(StoredReport.fromReport(report));
      return id;
    });
  }

  /// Reads a single report by its local Isar id.
  Future<TriageReport?> getReport(int id) async {
    final record = await _isar.storedReports.get(id);
    return record?.toReport();
  }

  /// Returns every cached report, newest first.
  Future<List<TriageReport>> getAllReports() async {
    final records = await _isar.storedReports.where().findAll();
    final reports = records.map((record) => record.toReport()).toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return reports;
  }

  /// Returns all cached reports for one patient.
  Future<List<TriageReport>> getReportsForPatient(String patientId) async {
    final records = await _isar.storedReports
        .where()
        .patientIdEqualTo(patientId)
        .findAll();
    return records.map((record) => record.toReport()).toList();
  }

  /// Deletes a cached report. Returns true when a record was removed.
  Future<bool> deleteReport(int id) {
    return _isar.writeTxn(() => _isar.storedReports.delete(id));
  }

  /// Removes all cached reports. Primarily useful in tests and reset flows.
  Future<void> clear() {
    return _isar.writeTxn(() => _isar.storedReports.clear());
  }

  Future<void> close() => _isar.close();
}
