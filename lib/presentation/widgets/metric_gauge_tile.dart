import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'tactical_icon_button.dart';

/// Vital metric with mono readout, status bar, slider and 48dp micro-stepper.
class MetricGaugeTile extends StatelessWidget {
  const MetricGaugeTile({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
    required this.min,
    required this.max,
    required this.step,
    required this.statusColor,
    required this.onChanged,
  });

  final String label;
  final double value;
  final String unit;
  final double min;
  final double max;
  final double step;
  final Color statusColor;
  final ValueChanged<double> onChanged;

  String get _displayValue => step >= 1
      ? value.round().toString()
      : value.toStringAsFixed(1);

  @override
  Widget build(BuildContext context) {
    final progress = max == min ? 0.0 : ((value - min) / (max - min)).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              label.toUpperCase(),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.secondaryText,
                letterSpacing: 1,
              ),
            ),
            const Spacer(),
            Text(
              '$_displayValue $unit',
              style: AppTheme.mono(size: 16, color: statusColor),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 4,
            backgroundColor: AppColors.slateBorder,
            color: statusColor,
          ),
        ),
        Row(
          children: <Widget>[
            TacticalIconButton(
              key: Key('${label.toLowerCase().replaceAll(' ', '-')}-decrement'),
              icon: Icons.remove,
              tooltip: 'Decrease $label',
              onPressed: value > min ? () => onChanged(value - step) : null,
            ),
            Expanded(
              child: SizedBox(
                height: 48,
                child: Slider(
                  value: value,
                  min: min,
                  max: max,
                  onChanged: onChanged,
                ),
              ),
            ),
            TacticalIconButton(
              key: Key('${label.toLowerCase().replaceAll(' ', '-')}-increment'),
              icon: Icons.add,
              tooltip: 'Increase $label',
              onPressed: value < max ? () => onChanged(value + step) : null,
            ),
          ],
        ),
      ],
    );
  }
}
