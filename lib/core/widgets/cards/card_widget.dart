import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Card genérico padronizado.
///
/// Exemplo:
/// ```dart
/// AbelyCard(
///   onTap: () {
///     // Ação ao tocar no card
///   },
///   child: Text('Conteúdo do card'),
/// )
/// ```
class AbelyCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final bool hasShadow;

  const AbelyCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.hasShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: hasShadow ? 6 : 0,
      shadowColor: Get.theme.colorScheme.shadow.withValues(alpha: 0.25),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.large),
      ),
      color: Get.theme.colorScheme.surface,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: padding ?? const EdgeInsets.all(AppSpacing.md),
          child: child,
        ),
      ),
    );
  }
}
