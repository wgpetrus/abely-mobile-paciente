import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../app_theme.dart';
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
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: Get.theme.colorScheme.surface,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  AbelyAvatar.large(
                    imageUrl: imageUrl,
                    name: name,
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: IconButton(
                      icon: FaIcon(
                        isFavorite
                            ? FontAwesomeIcons.solidHeart
                            : FontAwesomeIcons.heart,
                        size: 20,
                        color: isFavorite
                            ? Get.theme.semanticColors.error
                            : Get.theme.colorScheme.onSurface,
                      ),
                      onPressed: onFavoriteTap,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                name,
                style: Get.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Text(
                specialty,
                style: Get.textTheme.bodySmall?.copyWith(
                  color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              AbelyRating(
                rating: rating,
                size: 16,
                showNumber: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
