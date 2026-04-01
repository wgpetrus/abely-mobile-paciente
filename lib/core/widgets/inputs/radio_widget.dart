import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Radio button padronizado do aplicativo.
///
/// Fornece seleção única entre múltiplas opções com design consistente.
///
/// Exemplo:
/// ```dart
/// AbelyRadio<String>(
///   label: 'Sim',
///   value: 'sim',
///   groupValue: respostaSelecionada,
///   onChanged: (valor) => setState(() => respostaSelecionada = valor),
/// )
/// ```
class AbelyRadio<T> extends StatelessWidget {
  /// Texto do radio button.
  final String label;

  /// Valor desta opção.
  final T value;

  /// Valor selecionado do grupo.
  final T? groupValue;

  /// Callback chamado quando o valor muda.
  final void Function(T?) onChanged;

  const AbelyRadio({
    super.key,
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm, horizontal: AppSpacing.md),
        child: Row(
          children: [
            Radio<T>(
              value: value,
              groupValue: groupValue,
              onChanged: onChanged,
              activeColor: Get.theme.colorScheme.primary,
              materialTapTargetSize: MaterialTapTargetSize.padded,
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
