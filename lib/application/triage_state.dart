import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/triage_report.dart';

part 'triage_state.freezed.dart';

/// Lifecycle of a single triage evaluation.
@freezed
sealed class TriageState with _$TriageState {
  const factory TriageState.initial() = TriageInitial;

  const factory TriageState.analyzing() = TriageAnalyzing;

  const factory TriageState.toolCalling(String toolName) = TriageToolCalling;

  const factory TriageState.completed(TriageReport report) = TriageCompleted;

  const factory TriageState.error(String message) = TriageError;
}
