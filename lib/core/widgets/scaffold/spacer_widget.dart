import 'package:flutter/material.dart';
import 'package:abely/app_theme.dart';

/// Espaçamento padronizado vertical e horizontal.
///
/// Usa internamente os valores de [AppSpacing] para garantir consistência.
///
/// Variações verticais:
/// - [AbelySpacer.small]: 6px (AppSpacing.sm)
/// - [AbelySpacer.medium]: 12px (AppSpacing.md)
/// - [AbelySpacer.large]: 24px (AppSpacing.lg)
/// - [AbelySpacer.xlarge]: 36px (AppSpacing.xl)
///
/// Variações horizontais:
/// - [AbelySpacer.horizontalSmall]: 6px (AppSpacing.sm)
/// - [AbelySpacer.horizontalMedium]: 12px (AppSpacing.md)
/// - [AbelySpacer.horizontalLarge]: 24px (AppSpacing.lg)
/// - [AbelySpacer.horizontalXlarge]: 36px (AppSpacing.xl)
///
/// Exemplo de uso:
/// ```dart
/// // Vertical
/// AbelySpacer.medium()
///
/// // Horizontal
/// AbelySpacer.horizontalMedium()
/// ```
class AbelySpacer extends StatelessWidget {
  final double? height;
  final double? width;

  const AbelySpacer({
    super.key,
    this.height,
    this.width,
  }) : assert(height != null || width != null, 'Pelo menos height ou width deve ser fornecido');

  /// Espaçamento vertical pequeno de 6px (AppSpacing.sm).
  factory AbelySpacer.small() {
    return const AbelySpacer(height: AppSpacing.sm);
  }

  /// Espaçamento vertical médio de 12px (AppSpacing.md).
  factory AbelySpacer.medium() {
    return const AbelySpacer(height: AppSpacing.md);
  }

  /// Espaçamento vertical grande de 24px (AppSpacing.lg).
  factory AbelySpacer.large() {
    return const AbelySpacer(height: AppSpacing.lg);
  }

  /// Espaçamento vertical extra grande de 36px (AppSpacing.xl).
  factory AbelySpacer.xlarge() {
    return const AbelySpacer(height: AppSpacing.xl);
  }

  /// Espaçamento horizontal pequeno de 6px (AppSpacing.sm).
  factory AbelySpacer.horizontalSmall() {
    return const AbelySpacer(width: AppSpacing.sm);
  }

  /// Espaçamento horizontal médio de 12px (AppSpacing.md).
  factory AbelySpacer.horizontalMedium() {
    return const AbelySpacer(width: AppSpacing.md);
  }

  /// Espaçamento horizontal grande de 24px (AppSpacing.lg).
  factory AbelySpacer.horizontalLarge() {
    return const AbelySpacer(width: AppSpacing.lg);
  }

  /// Espaçamento horizontal extra grande de 36px (AppSpacing.xl).
  factory AbelySpacer.horizontalXlarge() {
    return const AbelySpacer(width: AppSpacing.xl);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height, width: width);
  }
}
