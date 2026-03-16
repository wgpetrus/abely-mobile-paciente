import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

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
            iconData = FontAwesomeIcons.solidStar;
          } else if (difference >= 0.5) {
            iconData = FontAwesomeIcons.starHalfStroke;
          } else {
            iconData = FontAwesomeIcons.star;
          }

          return Padding(
            padding: EdgeInsets.only(right: index < 4 ? 4 : 0),
            child: FaIcon(
              iconData,
              size: iconSize,
              color: difference > 0
                  ? Get.theme.semanticColors.amber
                  : Get.theme.colorScheme.outline.withValues(alpha: 0.3),
            ),
          );
        }),
        if (showNumber) ...[
          const SizedBox(width: 8),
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
