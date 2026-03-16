import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: [
            Checkbox(
              value: value,
              onChanged: onChanged,
              activeColor: Get.theme.colorScheme.primary,
              materialTapTargetSize: MaterialTapTargetSize.padded,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            const SizedBox(width: 8),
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
