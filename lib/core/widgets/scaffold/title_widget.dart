import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Título padronizado para seções.
///
/// Usa tipografia do tema e suporta subtítulo opcional.
///
/// Exemplo de uso:
/// ```dart
/// AbelyTitle(
///   text: 'Meus Agendamentos',
///   subtitle: 'Consultas marcadas',
///   alignment: TextAlign.left,
/// )
/// ```
class AbelyTitle extends StatelessWidget {
  final String text;
  final String? subtitle;
  final TextAlign alignment;
  final TextStyle? style;

  const AbelyTitle({
    super.key,
    required this.text,
    this.subtitle,
    this.alignment = TextAlign.left,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment == TextAlign.center
          ? CrossAxisAlignment.center
          : alignment == TextAlign.right
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: style ?? Get.textTheme.headlineMedium?.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
            color: Get.theme.colorScheme.onSurface,
          ),
          textAlign: alignment,
        ),
        if (subtitle != null) ...[
          AbelySpacer.small(),
          Text(
            subtitle!,
            style: Get.textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            textAlign: alignment,
          ),
        ],
      ],
    );
  }
}
