import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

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
          style: style ?? Get.textTheme.headlineMedium,
          textAlign: alignment,
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 6),
          Text(
            subtitle!,
            style: Get.textTheme.bodyMedium?.copyWith(
              color: Get.theme.semanticColors.greyMedium,
            ),
            textAlign: alignment,
          ),
        ],
      ],
    );
  }
}
