import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Exibição de avaliação com estrelas.
///
/// Exibe rating de 0 a 5 usando ícones de estrela.
/// Opcionalmente mostra o valor numérico ao lado das estrelas.
///
/// Exemplo:
/// ```dart
/// AbelyRating(rating: 4.5)
/// AbelyRating(rating: 3.8, showNumber: true)
/// AbelyRating(rating: 5.0, size: 20)
/// ```
class AbelyRating extends StatelessWidget {
  final double rating;
  final double? size;
  final bool showNumber;

  const AbelyRating({
    super.key,
    required this.rating,
    this.size,
    this.showNumber = false,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = size ?? 16.0;
    final normalizedRating = rating.clamp(0.0, 5.0);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (index) {
          final difference = normalizedRating - index;

          IconData iconData;
          if (difference >= 1.0) {
            iconData = FluentIcons.star_24_filled;
          } else if (difference >= 0.5) {
            iconData = FluentIcons.star_half_24_regular;
          } else {
            iconData = FluentIcons.star_24_regular;
          }

          return Padding(
            padding: EdgeInsets.only(right: index < 4 ? 4 : 0),
            child: Icon(
              iconData,
              size: iconSize,
              color: difference > 0
                  ? Get.theme.warning
                  : Get.theme.colorScheme.outline.withValues(alpha: 0.3),
            ),
          );
        }),
        if (showNumber) ...[
          AbelySpacer.horizontalSmall(),
          Text(
            normalizedRating.toStringAsFixed(1),
            style: Get.textTheme.bodySmall?.copyWith(
              fontSize: 14,
              color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.7),
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ],
    );
  }
}
