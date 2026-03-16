import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Divisor visual padronizado.
///
/// Suporta orientação horizontal e vertical com cores do tema.
///
/// Exemplo de uso:
/// ```dart
/// AbelyDivider()
///
/// AbelyDivider(
///   thickness: 2,
///   isVertical: true,
/// )
/// ```
class AbelyDivider extends StatelessWidget {
  final double? thickness;
  final Color? color;
  final bool isVertical;

  const AbelyDivider({
    super.key,
    this.thickness,
    this.color,
    this.isVertical = false,
  });

  @override
  Widget build(BuildContext context) {
    final dividerColor = color ?? Get.theme.colorScheme.outline.withValues(alpha: 0.2);
    final dividerThickness = thickness ?? 1;

    if (isVertical) {
      return Container(
        width: dividerThickness,
        color: dividerColor,
      );
    }

    return Divider(
      thickness: dividerThickness,
      color: dividerColor,
      height: dividerThickness,
    );
  }
}
