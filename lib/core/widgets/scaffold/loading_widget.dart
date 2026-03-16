import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Indicador de carregamento padronizado.
///
/// Variações disponíveis:
/// - [AbelyLoading.default]: Indicador padrão inline
/// - [AbelyLoading.fullScreen]: Indicador em tela cheia com overlay
/// - [AbelyLoading.inline]: Indicador pequeno inline
///
/// Exemplo de uso:
/// ```dart
/// AbelyLoading.default()
///
/// AbelyLoading.fullScreen()
///
/// AbelyLoading.inline()
/// ```
class AbelyLoading extends StatelessWidget {
  final double? size;
  final Color? color;
  final bool isFullScreen;

  const AbelyLoading({
    super.key,
    this.size,
    this.color,
    this.isFullScreen = false,
  });

  /// Indicador padrão inline.
  factory AbelyLoading.defaultLoading() {
    return const AbelyLoading(
      size: 40,
    );
  }

  /// Indicador em tela cheia com overlay.
  factory AbelyLoading.fullScreen() {
    return const AbelyLoading(
      size: 50,
      isFullScreen: true,
    );
  }

  /// Indicador pequeno inline.
  factory AbelyLoading.inline() {
    return const AbelyLoading(
      size: 24,
    );
  }

  @override
  Widget build(BuildContext context) {
    final indicator = SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(
          color ?? Get.theme.colorScheme.primary,
        ),
        strokeWidth: size != null && size! < 30 ? 2.5 : 3.5,
      ),
    );

    if (isFullScreen) {
      return Container(
        color: Get.theme.colorScheme.surface.withValues(alpha: 0.8),
        child: Center(child: indicator),
      );
    }

    return Center(child: indicator);
  }
}
