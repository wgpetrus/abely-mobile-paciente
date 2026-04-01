import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import '../media/avatar_widget.dart';
import '../rating_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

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
        borderRadius: BorderRadius.circular(AppRadius.large),
      ),
      color: Get.theme.colorScheme.surface,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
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
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          child: Icon(
                            isFavorite
                                ? FluentIcons.heart_24_filled
                                : FluentIcons.heart_24_regular,
                            size: 18,
                            color: isFavorite
                                ? Get.theme.error
                                : Get.theme.colorScheme.onSurface.withValues(alpha: 0.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              AbelySpacer.medium(),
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
              SizedBox(height: AppSpacing.sm / 1.5),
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
              AbelySpacer.small(),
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
