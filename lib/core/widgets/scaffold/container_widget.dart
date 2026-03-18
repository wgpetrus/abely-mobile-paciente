import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Container padronizado com configurações de tema.
///
/// Aplica borderRadius médio (8px) por padrão e usa cores do tema.
///
/// Exemplo de uso:
/// ```dart
/// AbelyContainer(
///   padding: EdgeInsets.all(AppSpacing.md),
///   hasShadow: true,
///   child: Text('Conteúdo'),
/// )
/// ```
class AbelyContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? color;
  final double? borderRadius;
  final bool hasShadow;
  final Border? border;

  const AbelyContainer({
    super.key,
    required this.child,
    this.padding,
    this.color,
    this.borderRadius,
    this.hasShadow = false,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    // No tema escuro, usa cor transparente para manter o fundo igual à tela
    // No tema claro, usa surface (que é igual ao background)
    final defaultColor = Get.isDarkMode 
        ? Colors.transparent 
        : Get.theme.colorScheme.surface;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? defaultColor,
        borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.large),
        border: border,
        boxShadow: hasShadow
            ? [
                BoxShadow(
                  color: Get.theme.colorScheme.shadow.withValues(alpha: 0.15),
                  blurRadius: AppSpacing.md,
                  offset: Offset(0, AppSpacing.sm / 1.5),
                  spreadRadius: 0,
                ),
              ]
            : null,
      ),
      child: child,
    );
  }
}
