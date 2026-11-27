import 'dart:typed_data';

import 'distress_payload.dart';

/// Binary codec used for compact distress signals.
abstract class PayloadCompressor {
  /// Encodes [payload] into a packet no larger than the BLE size budget.
  Uint8List encode(DistressPayload payload);

  /// Decodes a packet, throwing [FormatException] for corrupt or unknown data.
  DistressPayload decode(Uint8List bytes);
}
