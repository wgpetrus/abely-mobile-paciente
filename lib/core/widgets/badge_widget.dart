import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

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
      backgroundColor: Get.theme.success.withValues(alpha: 0.1),
      textColor: Get.theme.success,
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
      backgroundColor: Get.theme.error.withValues(alpha: 0.1),
      textColor: Get.theme.error,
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
      backgroundColor: Get.theme.warning.withValues(alpha: 0.1),
      textColor: Get.theme.warning,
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
      backgroundColor: Get.theme.info.withValues(alpha: 0.1),
      textColor: Get.theme.info,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.medium),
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
            AbelySpacer.horizontalSmall(),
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
