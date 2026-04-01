import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Slider de range padronizado para seleção de faixa de valores.
/// 
/// Usado principalmente para filtros de preço e intervalos numéricos.
class AbelyRangeSlider extends StatelessWidget {
  final double min;
  final double max;
  final RangeValues values;
  final ValueChanged<RangeValues> onChanged;
  final String? prefix;
  final String? suffix;
  final int? divisions;
  final bool showLabels;

  const AbelyRangeSlider({
    super.key,
    required this.min,
    required this.max,
    required this.values,
    required this.onChanged,
    this.prefix,
    this.suffix,
    this.divisions,
    this.showLabels = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showLabels)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatValue(values.start),
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: Get.theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  _formatValue(values.end),
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: Get.theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        if (showLabels) AbelySpacer.small(),
        SfRangeSlider(
          min: min,
          max: max,
          values: SfRangeValues(values.start, values.end),
          onChanged: (SfRangeValues newValues) {
            onChanged(RangeValues(newValues.start, newValues.end));
          },
          stepSize: divisions != null ? (max - min) / divisions! : null,
          activeColor: Get.theme.colorScheme.primary,
          inactiveColor: Get.isDarkMode 
              ? AppColors.surfaceDark.withOpacity(0.3)
              : AppColors.borderLine,
          thumbShape: const SfThumbShape(),
          overlayShape: const SfOverlayShape(),
          trackShape: const SfTrackShape(),
        ),
      ],
    );
  }

  String _formatValue(double value) {
    final formattedValue = value.toStringAsFixed(0);
    return '${prefix ?? ''}$formattedValue${suffix ?? ''}';
  }
}



