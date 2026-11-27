import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:rescue_agent/domain/consciousness_level.dart';
import 'package:rescue_agent/domain/patient_vitals.dart';
import 'package:rescue_agent/domain/triage_report.dart';
import 'package:rescue_agent/domain/triage_severity.dart';
import 'package:rescue_agent/infrastructure/local_storage_service.dart';

TriageReport buildReport({
  required String patientId,
  TriageSeverity severity = TriageSeverity.yellowDelayed,
  int heartRate = 96,
}) {
  return TriageReport(
    patientId: patientId,
    timestamp: DateTime.utc(2026, 11, 27, 10, 0, 0),
    vitals: PatientVitals(
      heartRateBpm: heartRate,
      respiratoryRate: 22,
      systolicBp: 110,
      consciousness: ConsciousnessLevel.alert,
    ),
    severity: severity,
    symptomDescription: 'Severe burn on right hand.',
    latitude: 31.5204,
    longitude: 74.3587,
  );
}

void main() {
  late Directory directory;
  late LocalStorageService storage;

  setUpAll(() async {
    await Isar.initializeIsarCore(download: true);
  });

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('rescueagent_isar_');
    storage = await LocalStorageService.open(directory: directory.path);
  });

  tearDown(() async {
    await storage.close();
    if (directory.existsSync()) {
      directory.deleteSync(recursive: true);
    }
  });

  group('LocalStorageService Isar CRUD', () {
    test('saves a report and restores it losslessly by id', () async {
      final report = buildReport(patientId: 'patient-001');

      final id = await storage.saveReport(report);
      final restored = await storage.getReport(id);

      expect(id, greaterThan(0));
      expect(restored, isNotNull);
      expect(restored!.patientId, report.patientId);
      expect(restored.timestamp, report.timestamp);
      expect(restored.vitals, report.vitals);
      expect(restored.severity, TriageSeverity.yellowDelayed);
      expect(restored.symptomDescription, report.symptomDescription);
      expect(restored.latitude, report.latitude);
      expect(restored.longitude, report.longitude);
    });

    test('lists all reports newest first', () async {
      final older = buildReport(
        patientId: 'patient-002',
        severity: TriageSeverity.greenMinor,
      );
      final newer = TriageReport(
        patientId: 'patient-003',
        timestamp: DateTime.utc(2026, 11, 27, 11, 30, 0),
        vitals: older.vitals,
        severity: TriageSeverity.redImmediate,
        symptomDescription: 'No radial pulse.',
      );

      await storage.saveReport(older);
      await storage.saveReport(newer);

      final all = await storage.getAllReports();
      expect(all, hasLength(2));
      expect(all.first.patientId, 'patient-003');
      expect(all.last.patientId, 'patient-002');
    });

    test('queries cached reports by patient id', () async {
      await storage.saveReport(buildReport(patientId: 'patient-A'));
      await storage.saveReport(buildReport(patientId: 'patient-B'));
      await storage.saveReport(
        buildReport(patientId: 'patient-A', heartRate: 120),
      );

      final found = await storage.getReportsForPatient('patient-A');
      expect(found, hasLength(2));
      expect(found.every((report) => report.patientId == 'patient-A'), isTrue);
    });

    test('deletes a report and can clear the cache', () async {
      final id = await storage.saveReport(buildReport(patientId: 'patient-004'));
      expect(await storage.getReport(id), isNotNull);

      expect(await storage.deleteReport(id), isTrue);
      expect(await storage.getReport(id), isNull);

      await storage.saveReport(buildReport(patientId: 'patient-005'));
      await storage.clear();
      expect(await storage.getAllReports(), isEmpty);
    });
  });
}
