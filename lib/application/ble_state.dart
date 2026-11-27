import 'package:freezed_annotation/freezed_annotation.dart';

part 'ble_state.freezed.dart';

/// Lifecycle of the peer-to-peer distress relay.
///
/// Every variant carries the same telemetry so the application layer can read
/// peer count, broadcasting state and system messages without pattern
/// matching on the current phase.
@freezed
sealed class BleMeshState with _$BleMeshState {
  const factory BleMeshState.disabled({
    @Default(0) int peerCount,
    @Default(false) bool broadcasting,
    @Default(<String>[]) List<String> messages,
  }) = BleMeshDisabled;

  const factory BleMeshState.scanning({
    @Default(0) int peerCount,
    @Default(false) bool broadcasting,
    @Default(<String>[]) List<String> messages,
  }) = BleMeshScanning;

  const factory BleMeshState.advertising({
    @Default(0) int peerCount,
    @Default(true) bool broadcasting,
    @Default(<String>[]) List<String> messages,
  }) = BleMeshAdvertising;

  const factory BleMeshState.active({
    @Default(0) int peerCount,
    @Default(false) bool broadcasting,
    @Default(<String>[]) List<String> messages,
  }) = BleMeshActive;

  const factory BleMeshState.error(
    String message, {
    @Default(0) int peerCount,
    @Default(false) bool broadcasting,
    @Default(<String>[]) List<String> messages,
  }) = BleMeshError;
}
