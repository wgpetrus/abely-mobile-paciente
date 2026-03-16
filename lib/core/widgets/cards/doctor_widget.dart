import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app_theme.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../media/avatar_widget.dart';
import '../rating_widget.dart';

/// Card de médico para exibição em grid.
///
/// Exemplo:
/// ```dart
/// AbelyDoctorCard(
///   name: 'Dr. João Silva',
///   specialty: 'Cardiologista',
///   rating: 4.5,
///   isFavorite: false,
///   onTap: () {
///     // Navegar para perfil do médico
///   },
///   onFavoriteTap: () {
///     // Alternar favorito
///   },
/// )
/// ```
class AbelyDoctorCard extends StatelessWidget {
  final String name;
  final String specialty;
  final String? imageUrl;
  final double rating;
  final bool isFavorite;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;

  const AbelyDoctorCard({
    super.key,
    required this.name,
    required this.specialty,
    this.imageUrl,
    required this.rating,
    required this.isFavorite,
    this.onTap,
    this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shadowColor: Get.theme.colorScheme.shadow.withValues(alpha: 0.25),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: Get.theme.colorScheme.surface,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  AbelyAvatar.large(
                    imageUrl: imageUrl,
                    name: name,
                  ),
                  Positioned(
                    top: -6,
                    right: -6,
                    child: Material(
                      elevation: 4,
                      shadowColor: Get.theme.colorScheme.shadow.withValues(alpha: 0.2),
                      shape: const CircleBorder(),
                      color: Get.theme.colorScheme.surface,
                      child: GestureDetector(
                        onTap: onFavoriteTap,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: FaIcon(
                            isFavorite
                                ? FontAwesomeIcons.solidHeart
                                : FontAwesomeIcons.heart,
                            size: 18,
                            color: isFavorite
                                ? Get.theme.semanticColors.error
                                : Get.theme.colorScheme.onSurface.withValues(alpha: 0.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                name,
                style: Get.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                specialty,
                style: Get.textTheme.bodySmall?.copyWith(
                  color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  fontSize: 13,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              AbelyRating(
                rating: rating,
                size: 14,
                showNumber: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
