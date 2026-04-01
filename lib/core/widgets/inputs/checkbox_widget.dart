import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Checkbox padronizado do aplicativo.
///
/// Exemplo:
/// ```dart
/// AbelyCheckbox(
///   label: 'Aceito os termos de uso',
///   value: aceitouTermos,
///   onChanged: (value) => setState(() => aceitouTermos = value ?? false),
/// )
/// ```
class AbelyCheckbox extends StatelessWidget {
  final String label;
  final bool value;
  final void Function(bool?) onChanged;

  const AbelyCheckbox({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm, horizontal: AppSpacing.sm / 1.5),
        child: Row(
          children: [
            Checkbox(
              value: value,
              onChanged: onChanged,
              activeColor: Get.theme.colorScheme.primary,
              materialTapTargetSize: MaterialTapTargetSize.padded,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.small * 1.5),
              ),
            ),
            AbelySpacer.horizontalSmall(),
            Expanded(
              child: Text(
                label,
                style: Get.textTheme.bodyLarge?.copyWith(
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
