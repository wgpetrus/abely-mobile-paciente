import 'package:flutter/material.dart';
import 'package:abely/app_theme.dart';

/// Espaçamento padronizado vertical.
///
/// Usa internamente os valores de [AppSpacing] para garantir consistência.
///
/// Variações disponíveis:
/// - [AbelySpacer.small]: 6px (AppSpacing.sm)
/// - [AbelySpacer.medium]: 12px (AppSpacing.md)
/// - [AbelySpacer.large]: 24px (AppSpacing.lg)
/// - [AbelySpacer.xlarge]: 36px (AppSpacing.xl)
///
/// Exemplo de uso:
/// ```dart
/// AbelySpacer.medium()
///
/// AbelySpacer.large()
/// ```
class AbelySpacer extends StatelessWidget {
  final double height;

  const AbelySpacer({
    super.key,
    required this.height,
  });

  /// Espaçamento pequeno de 6px (AppSpacing.sm).
  factory AbelySpacer.small() {
    return const AbelySpacer(height: AppSpacing.sm);
  }

  /// Espaçamento médio de 12px (AppSpacing.md).
  factory AbelySpacer.medium() {
    return const AbelySpacer(height: AppSpacing.md);
  }

  /// Espaçamento grande de 24px (AppSpacing.lg).
  factory AbelySpacer.large() {
    return const AbelySpacer(height: AppSpacing.lg);
  }

  /// Espaçamento extra grande de 36px (AppSpacing.xl).
  factory AbelySpacer.xlarge() {
    return const AbelySpacer(height: AppSpacing.xl);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height);
  }
}
