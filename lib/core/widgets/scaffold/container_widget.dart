import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Container padronizado com configurações de tema.
///
/// Aplica borderRadius de 12px por padrão e usa cores do tema.
///
/// Exemplo de uso:
/// ```dart
/// AbelyContainer(
///   padding: EdgeInsets.all(12),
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
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius ?? 16),
        border: border,
        boxShadow: hasShadow
            ? [
                BoxShadow(
                  color: Get.theme.colorScheme.shadow.withValues(alpha: 0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                  spreadRadius: 0,
                ),
              ]
            : null,
      ),
      child: child,
    );
  }
}
