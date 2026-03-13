import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: Get.textTheme.bodyLarge,
                ),
              ),
              const SizedBox(width: 12),
              Switch(
                value: value,
                onChanged: onChanged,
                activeColor: Get.theme.colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
