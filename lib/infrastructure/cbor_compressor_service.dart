import 'dart:typed_data';

import 'package:cbor/cbor.dart';
import 'package:uuid/uuid.dart';

import '../domain/ble/distress_payload.dart';
import '../domain/ble/payload_compressor.dart';

/// Encodes the compact distress subset as a CBOR array.
///
/// Layout: `[version, patientId(16 bytes), timestampMs, latitude, longitude,
/// severity, vitalFlags, hopCount]`. The first field is the protocol version
/// byte and is validated on every decode so future layouts can be rejected
/// safely rather than misparsed.
class CBORCompressorService implements PayloadCompressor {
  const CBORCompressorService();

  static const int protocolVersion = 1;
  static const int maxPacketBytes = 100;
  static const int fieldCount = 8;
  // Written as arithmetic so dart2js does not reject a >53-bit literal.
  static const int _maxUint64 = 9223372036 * 1000000000 + 854775807;

  @override
  Uint8List encode(DistressPayload payload) {
    if (payload.version != protocolVersion) {
      throw FormatException(
        'Unsupported distress protocol version ${payload.version}.',
      );
    }

    final patientBytes = Uuid.parseHex128AsByteList(payload.patientId);
    _checkUint(payload.timestamp, 'timestamp', max: _maxUint64);
    _checkUint(payload.severity, 'severity', max: 255);
    _checkUint(payload.vitalFlags, 'vitalFlags', max: 255);
    _checkUint(payload.hopCount, 'hopCount', max: 255);

    final packet = Uint8List.fromList(
      cbor.encode(
        CborList(<CborValue>[
          CborSmallInt(protocolVersion),
          CborBytes(patientBytes),
          CborSmallInt(payload.timestamp),
          _float32(payload.latitude, 'latitude'),
          _float32(payload.longitude, 'longitude'),
          CborSmallInt(payload.severity),
          CborSmallInt(payload.vitalFlags),
          CborSmallInt(payload.hopCount),
        ]),
      ),
    );

    if (packet.length > maxPacketBytes) {
      throw FormatException(
        'Distress packet is ${packet.length} bytes; limit is $maxPacketBytes.',
      );
    }
    return packet;
  }

  @override
  DistressPayload decode(Uint8List bytes) {
    if (bytes.isEmpty) {
      throw const FormatException('Distress packet is empty.');
    }

    final CborValue decoded;
    try {
      decoded = cbor.decode(bytes);
    } on FormatException {
      rethrow;
    } catch (error) {
      throw FormatException('Malformed CBOR distress packet: $error');
    }

    if (decoded is! CborList || decoded.length != fieldCount) {
      throw FormatException(
        'Expected a CBOR array of $fieldCount fields, got ${decoded.runtimeType}.',
      );
    }

    final version = _asInt(decoded[0], 'version');
    if (version != protocolVersion) {
      throw FormatException(
        'Unsupported distress protocol version $version; '
        'expected $protocolVersion.',
      );
    }

    final patientField = decoded[1];
    if (patientField is! CborBytes || patientField.bytes.length != 16) {
      throw const FormatException('Patient id must be 16 raw UUID bytes.');
    }
    final patientId = Uuid.unparse(patientField.bytes);

    final timestamp = _asInt(decoded[2], 'timestamp');
    _checkUint(timestamp, 'timestamp', max: _maxUint64);

    final latitude = _asDouble(decoded[3], 'latitude');
    final longitude = _asDouble(decoded[4], 'longitude');
    _checkCoordinate(latitude, 'latitude', 90);
    _checkCoordinate(longitude, 'longitude', 180);

    final severity = _asInt(decoded[5], 'severity', max: 255);
    final vitalFlags = _asInt(decoded[6], 'vitalFlags', max: 255);
    final hopCount = _asInt(decoded[7], 'hopCount', max: 255);

    return DistressPayload(
      version: version,
      patientId: patientId,
      timestamp: timestamp,
      latitude: latitude,
      longitude: longitude,
      severity: severity,
      vitalFlags: vitalFlags,
      hopCount: hopCount,
    );
  }

  static void _checkUint(int value, String field, {required int max}) {
    if (value < 0 || value > max) {
      throw FormatException('$field must be between 0 and $max, got $value.');
    }
  }

  static void _checkCoordinate(double value, String field, int limit) {
    if (!value.isFinite || value < -limit || value > limit) {
      throw FormatException(
        '$field must be a finite value between -$limit and $limit.',
      );
    }
  }

  static CborFloat _float32(double value, String field) {
    _checkCoordinate(value, field, field == 'latitude' ? 90 : 180);

    // Quantize to float32 first: the cbor encoder only accepts values that are
    // already exactly representable in the requested precision.
    final buffer = ByteData(4);
    buffer.setFloat32(0, value);
    final float = CborFloat(buffer.getFloat32(0));
    float.floatPrecision();
    return float;
  }

  static int _asInt(CborValue value, String field, {int max = _maxUint64}) {
    final intValue = switch (value) {
      CborSmallInt() => value.value,
      CborInt() => value.toBigInt().bitLength > 63
          ? throw FormatException('$field is outside the uint64 range.')
          : value.toInt(),
      _ => throw FormatException('$field must be an integer.'),
    };
    _checkUint(intValue, field, max: max);
    return intValue;
  }

  static double _asDouble(CborValue value, String field) {
    return switch (value) {
      CborFloat() => value.value,
      CborInt() => value.toInt().toDouble(),
      _ => throw FormatException('$field must be a number.'),
    };
  }
}
