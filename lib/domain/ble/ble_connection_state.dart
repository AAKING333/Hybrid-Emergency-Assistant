import 'package:freezed_annotation/freezed_annotation.dart';

part 'ble_connection_state.freezed.dart';

/// Runtime state of the BLE subsystem or a peer connection.
enum BleConnectionStatus {
  unknown,
  ready,
  unsupported,
  unauthorized,
  poweredOff,
  scanning,
  advertising,
  connected,
  disconnected,
  error,
}

/// Observable BLE state emitted by the transport and mesh service.
@freezed
abstract class BleConnectionState with _$BleConnectionState {
  const factory BleConnectionState({
    required BleConnectionStatus status,
    String? deviceId,
    String? message,
  }) = _BleConnectionState;
}
