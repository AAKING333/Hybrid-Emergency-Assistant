import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../application/ble_notifier.dart';
import '../../application/ble_state.dart';
import '../../domain/ble/distress_payload.dart';
import '../theme/app_theme.dart';
import '../widgets/tactical_card.dart';

/// Dark tactical map with animated BLE radar rings instead of map pins.
class RadarScreen extends ConsumerStatefulWidget {
  const RadarScreen({super.key});

  static const LatLng userPosition = LatLng(51.5, -0.125);
  static const String darkTileUrl =
      'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png';

  @override
  ConsumerState<RadarScreen> createState() => _RadarScreenState();
}

class _RadarScreenState extends ConsumerState<RadarScreen>
    with TickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final ble = ref.read(bleMeshNotifierProvider.notifier);
      await ble.initialize();
      await ble.startScanning();
    });
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  List<CircleMarker> _circles(List<DistressPayload> peers, double phase) {
    final circles = <CircleMarker>[
      CircleMarker(
        point: RadarScreen.userPosition,
        radius: 24 + phase * 22,
        color: AppColors.tacticalCyan.withValues(alpha: 0.08),
        borderColor: AppColors.cyanSoft.withValues(alpha: 0.7 - phase * 0.35),
        borderStrokeWidth: 2,
      ),
      const CircleMarker(
        point: RadarScreen.userPosition,
        radius: 5,
        color: AppColors.tacticalCyan,
      ),
    ];

    for (final peer in peers) {
      final point = LatLng(peer.latitude, peer.longitude);
      final color = AppSeverity.color(peer.triageSeverity);
      for (var ring = 0; ring < 2; ring++) {
        circles.add(
          CircleMarker(
            point: point,
            radius: 18 + ring * 16 + phase * 20,
            color: color.withValues(alpha: 0.06),
            borderColor: color.withValues(alpha: 0.55 - phase * 0.3),
            borderStrokeWidth: 2,
          ),
        );
      }
      circles.add(
        CircleMarker(point: point, radius: 5, color: color),
      );
    }
    return circles;
  }

  @override
  Widget build(BuildContext context) {
    final bleState = ref.watch(bleMeshNotifierProvider);
    final peers = ref.watch(peerSignalsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: TacticalCard(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              children: <Widget>[
                const Icon(Icons.sensors_outlined,
                    size: 20, color: AppColors.cyanSoft),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  'PEERS ${peers.length.toString().padLeft(2, '0')}',
                  style: AppTheme.mono(size: 13, color: AppColors.cyanSoft),
                ),
                const Spacer(),
                Icon(
                  bleState.broadcasting
                      ? Icons.bluetooth_connected
                      : Icons.bluetooth_disabled,
                  size: 20,
                  color: bleState.broadcasting
                      ? AppColors.greenMinor
                      : AppColors.secondaryText,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  'BLE ${bleState.broadcasting ? 'ON' : 'OFF'}',
                  style: AppTheme.mono(
                    size: 13,
                    color: bleState.broadcasting
                        ? AppColors.greenMinor
                        : AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: Stack(
            children: <Widget>[
              FlutterMap(
                options: MapOptions(
                  initialCenter: RadarScreen.userPosition,
                  initialZoom: 14,
                ),
                children: <Widget>[
                  TileLayer(
                    urlTemplate: RadarScreen.darkTileUrl,
                    subdomains: const <String>['a', 'b', 'c', 'd'],
                    userAgentPackageName: 'com.rescueagent.app',
                  ),
                  const SimpleAttributionWidget(
                    backgroundColor: AppColors.surfaceSlate,
                    source: Text(
                      'OpenStreetMap contributors | CARTO',
                      style: TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 9,
                      ),
                    ),
                  ),
                  AnimatedBuilder(
                    animation: _pulse,
                    builder: (context, _) => CircleLayer(
                      circles: _circles(peers, _pulse.value),
                    ),
                  ),
                ],
              ),
              if (peers.isEmpty)
                Positioned(
                  top: AppSpacing.md,
                  left: AppSpacing.md,
                  right: AppSpacing.md,
                  child: TacticalCard(
                    child: Row(
                      children: <Widget>[
                        const Icon(
                          Icons.track_changes,
                          color: AppColors.yellowDelayed,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            bleState is BleMeshError
                                ? 'OFFLINE - BLE UNAVAILABLE'
                                : 'NO ACTIVE PEER SIGNALS',
                            style: AppTheme.mono(
                              size: 12,
                              color: AppColors.yellowDelayed,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
