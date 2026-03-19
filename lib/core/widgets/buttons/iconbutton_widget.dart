import 'package:flutter/material.dart';
import 'package:abely/app_theme.dart';

/// Botão de ícone padronizado.
///
/// REGRA OBRIGATÓRIA: Sempre usa cor primary (magenta).
///
/// Exemplo:
/// ```dart
/// AbelyIconButton(
///   icon: Icons.favorite,
///   onPressed: () => controller.favoritar(),
/// )
/// ```
class AbelyIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final double? size;

  const AbelyIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = size ?? 20;

    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: iconSize),
      color: AppColors.primary,
      style: IconButton.styleFrom(
        foregroundColor: AppColors.primary,
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.all(AppSpacing.md),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
      ),
    );
  }
}
