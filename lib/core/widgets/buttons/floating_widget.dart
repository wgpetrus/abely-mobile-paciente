import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Botão flutuante de ação.
///
/// Exemplo:
/// ```dart
/// AbelyFloatingButton(
///   icon: Icons.add,
///   label: 'Adicionar',
///   onPressed: () => controller.adicionar(),
/// )
/// ```
class AbelyFloatingButton extends StatelessWidget {
  final IconData icon;
  final String? label;
  final VoidCallback onPressed;

  const AbelyFloatingButton({
    super.key,
    required this.icon,
    this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    if (label != null) {
      return FloatingActionButton.extended(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label!),
        backgroundColor: Get.theme.colorScheme.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      );
    }

    return FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: Get.theme.colorScheme.primary,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon),
    );
  }
}
