import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Badge de status padronizado.
///
/// Variações:
/// - AbelyBadge.success(): Badge verde para status positivo
/// - AbelyBadge.error(): Badge vermelho para status de erro
/// - AbelyBadge.warning(): Badge amarelo para avisos
/// - AbelyBadge.info(): Badge azul para informações
///
/// Exemplo:
/// ```dart
/// AbelyBadge.success(text: 'Confirmado')
/// AbelyBadge.error(text: 'Cancelado', icon: Icons.close)
/// ```
class AbelyBadge extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Color backgroundColor;
  final Color textColor;

  const AbelyBadge({
    super.key,
    required this.text,
    this.icon,
    required this.backgroundColor,
    required this.textColor,
  });

  /// Badge verde para status positivo (ex: confirmado, ativo, sucesso).
  factory AbelyBadge.success({
    required String text,
    IconData? icon,
  }) {
    return AbelyBadge(
      text: text,
      icon: icon,
      backgroundColor: Get.theme.semanticColors.successBackground,
      textColor: Get.theme.semanticColors.successText,
    );
  }

  /// Badge vermelho para status de erro (ex: cancelado, erro, falha).
  factory AbelyBadge.error({
    required String text,
    IconData? icon,
  }) {
    return AbelyBadge(
      text: text,
      icon: icon,
      backgroundColor: Get.theme.semanticColors.errorBackground,
      textColor: Get.theme.semanticColors.errorText,
    );
  }

  /// Badge amarelo para avisos (ex: pendente, aguardando, atenção).
  factory AbelyBadge.warning({
    required String text,
    IconData? icon,
  }) {
    return AbelyBadge(
      text: text,
      icon: icon,
      backgroundColor: Get.theme.semanticColors.warningBackground,
      textColor: Get.theme.semanticColors.warningText,
    );
  }

  /// Badge azul para informações (ex: em andamento, processando).
  factory AbelyBadge.info({
    required String text,
    IconData? icon,
  }) {
    return AbelyBadge(
      text: text,
      icon: icon,
      backgroundColor: Get.theme.semanticColors.infoBackground,
      textColor: Get.theme.semanticColors.infoText,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 16,
              color: textColor,
            ),
            const SizedBox(width: 6),
          ],
          Text(
            text,
            style: Get.textTheme.bodySmall?.copyWith(
              fontSize: 13,
              color: textColor,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
