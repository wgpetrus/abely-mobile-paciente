import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Switch padronizado do aplicativo.
///
/// Exemplo:
/// ```dart
/// AbelySwitch(
///   label: 'Receber notificações',
///   value: receberNotificacoes,
///   onChanged: (value) => setState(() => receberNotificacoes = value),
/// )
/// ```
class AbelySwitch extends StatelessWidget {
  final String label;
  final bool value;
  final void Function(bool) onChanged;

  const AbelySwitch({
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
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm, horizontal: AppSpacing.md),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: Get.textTheme.bodyLarge?.copyWith(
                  fontSize: 15,
                ),
              ),
            ),
            AbelySpacer.horizontalMedium(),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: Get.theme.colorScheme.primary,
              materialTapTargetSize: MaterialTapTargetSize.padded,
            ),
          ],
        ),
      ),
    );
  }
}
