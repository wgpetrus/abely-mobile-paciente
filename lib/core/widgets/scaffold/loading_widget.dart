import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

/// Indicador de carregamento padronizado.
///
/// IMPORTANTE: Usa SpinKitPumpingHeart para loading geral.
/// Para loading de botão, usar FadingCircle (já implementado no AbelyButton).
///
/// Variações disponíveis:
/// - [AbelyLoading.general]: Indicador padrão inline (PumpingHeart)
/// - [AbelyLoading.fullScreen]: Indicador em tela cheia com overlay (PumpingHeart)
/// - [AbelyLoading.inline]: Indicador pequeno inline (PumpingHeart)
///
/// Exemplo de uso:
/// ```dart
/// AbelyLoading.general()
///
/// AbelyLoading.fullScreen()
///
/// AbelyLoading.inline()
/// ```
class AbelyLoading extends StatelessWidget {
  final double size;
  final bool isFullScreen;
  final Color? color;

  const AbelyLoading._({
    super.key,
    required this.size,
    this.isFullScreen = false,
    this.color,
  });

  /// Indicador geral padrão inline.
  factory AbelyLoading.general({Color? color}) {
    return AbelyLoading._(
      size: 40,
      color: color,
    );
  }

  /// Indicador em tela cheia com overlay.
  factory AbelyLoading.fullScreen({Color? color}) {
    return AbelyLoading._(
      size: 50,
      isFullScreen: true,
      color: color,
    );
  }

  /// Indicador pequeno inline.
  factory AbelyLoading.inline({Color? color}) {
    return AbelyLoading._(
      size: 24,
      color: color,
    );
  }

  @override
  Widget build(BuildContext context) {
    final indicator = SpinKitPumpingHeart(
      color: color ?? AppColors.primary,
      size: size,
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
