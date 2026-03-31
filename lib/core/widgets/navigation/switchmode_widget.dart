import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Toggle entre modos (ex: Login e SignUp).
///
/// Widget padronizado para alternar entre duas opções com visual destacado.
/// Similar ao AbelyButtonGroup mas com design específico para alternância de modos.
class AbelySwitchMode extends StatelessWidget {
  final List<String> options;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final double? height;

  const AbelySwitchMode({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onChanged,
    this.height,
  }) : assert(options.length == 2, 'AbelySwitchMode deve ter exatamente 2 opções');

  @override
  Widget build(BuildContext context) {
    final effectiveHeight = height ?? 56.0;

    return Container(
      height: effectiveHeight,
      decoration: BoxDecoration(
        color: Get.isDarkMode ? AppColors.surfaceDark : AppColors.neutralWhite,
        borderRadius: BorderRadius.circular(AppRadius.medium),
        border: Border.all(
          color: Get.isDarkMode ? AppColors.borderLine.withValues(alpha: 0.2) : AppColors.borderLine,
          width: 1,
        ),
      ),
      child: Row(
        children: List.generate(
          options.length,
          (index) => Expanded(
            child: GestureDetector(
              onTap: () => onChanged(index),
              child: Container(
                margin: EdgeInsets.all(AppSpacing.xs),
                decoration: BoxDecoration(
                  color: selectedIndex == index
                      ? AppColors.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.medium - 2),
                ),
                alignment: Alignment.center,
                child: Text(
                  options[index],
                  style: Get.textTheme.titleMedium?.copyWith(
                    color: selectedIndex == index
                        ? AppColors.neutralWhite
                        : Get.isDarkMode
                            ? AppColors.neutralWhite
                            : AppColors.neutralLoud,
                    fontWeight: selectedIndex == index
                        ? FontWeight.w600
                        : FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
