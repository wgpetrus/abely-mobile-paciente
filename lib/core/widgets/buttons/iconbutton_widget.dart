import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Botão de ícone padronizado.
///
/// Variações:
/// - AbelyIconButton.primary(): Ícone com fundo primário
/// - AbelyIconButton.secondary(): Ícone com fundo secundário
/// - AbelyIconButton.outlined(): Ícone com borda
///
/// Exemplo:
/// ```dart
/// AbelyIconButton.primary(
///   icon: Icons.favorite,
///   onPressed: () => controller.favoritar(),
/// )
/// ```
class AbelyIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final double? size;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final BorderSide? border;

  const AbelyIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.size,
    this.backgroundColor,
    this.foregroundColor,
    this.border,
  });

  /// Variação para ícone com fundo primário.
  factory AbelyIconButton.primary({
    required IconData icon,
    VoidCallback? onPressed,
    double? size,
  }) {
    return AbelyIconButton(
      icon: icon,
      onPressed: onPressed,
      size: size,
      backgroundColor: Get.theme.colorScheme.primary,
      foregroundColor: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Variação para ícone com fundo secundário.
  factory AbelyIconButton.secondary({
    required IconData icon,
    VoidCallback? onPressed,
    double? size,
  }) {
    return AbelyIconButton(
      icon: icon,
      onPressed: onPressed,
      size: size,
      backgroundColor: Get.theme.colorScheme.secondary,
      foregroundColor: Get.theme.colorScheme.onSecondary,
    );
  }

  /// Variação para ícone com borda.
  factory AbelyIconButton.outlined({
    required IconData icon,
    VoidCallback? onPressed,
    double? size,
    Color? foregroundColor,
  }) {
    return AbelyIconButton(
      icon: icon,
      onPressed: onPressed,
      size: size,
      foregroundColor: foregroundColor ?? Get.theme.colorScheme.primary,
      border: BorderSide(
        color: foregroundColor ?? Get.theme.colorScheme.primary,
        width: 2,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final iconSize = size ?? 20;
    
    if (border != null) {
      return IconButton(
        onPressed: onPressed,
        icon: Icon(icon, size: iconSize),
        color: foregroundColor,
        style: IconButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.all(AppSpacing.md),
          side: border,
          disabledForegroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.38),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.medium),
          ),
        ),
      );
    }

    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: iconSize),
      color: foregroundColor,
      style: IconButton.styleFrom(
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.all(AppSpacing.md),
        backgroundColor: backgroundColor,
        disabledBackgroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.12),
        disabledForegroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.38),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
      ),
    );
  }
}
