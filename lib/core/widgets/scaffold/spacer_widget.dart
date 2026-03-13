import 'package:flutter/material.dart';

/// Espaçamento padronizado vertical.
///
/// Variações disponíveis:
/// - [AbelySpacer.small]: 8px
/// - [AbelySpacer.medium]: 16px
/// - [AbelySpacer.large]: 24px
/// - [AbelySpacer.xlarge]: 32px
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

  /// Espaçamento pequeno de 8px.
  factory AbelySpacer.small() {
    return const AbelySpacer(height: 8);
  }

  /// Espaçamento médio de 16px.
  factory AbelySpacer.medium() {
    return const AbelySpacer(height: 16);
  }

  /// Espaçamento grande de 24px.
  factory AbelySpacer.large() {
    return const AbelySpacer(height: 24);
  }

  /// Espaçamento extra grande de 32px.
  factory AbelySpacer.xlarge() {
    return const AbelySpacer(height: 32);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height);
  }
}
