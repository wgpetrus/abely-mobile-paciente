import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import '../media/image_widget.dart';

/// Card de banner promocional.
///
/// Exemplo:
/// ```dart
/// AbelyBannerCard(
///   imageUrl: 'https://example.com/banner.jpg',
///   title: 'Promoção Especial',
///   subtitle: 'Consultas com 20% de desconto',
///   onTap: () {
///     // Ver detalhes da promoção
///   },
/// )
/// ```
class AbelyBannerCard extends StatelessWidget {
  final String? imageUrl;
  final String? title;
  final String? subtitle;
  final VoidCallback? onTap;

  const AbelyBannerCard({
    super.key,
    this.imageUrl,
    this.title,
    this.subtitle,
    this.onTap,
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
      clipBehavior: Clip.antiAlias,
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          children: [
            // imagem de fundo
            if (imageUrl != null)
              Positioned.fill(
                child: _buildImage(),
              )
            else
              Positioned.fill(
                child: Container(
                  color: Get.theme.colorScheme.primaryContainer,
                  child: Icon(
                    Icons.image_rounded,
                    size: 64,
                    color: Get.theme.colorScheme.primary.withValues(alpha: 0.3),
                  ),
                ),
              ),
            
            // gradiente para melhorar legibilidade do texto
            if (title != null || subtitle != null)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Get.theme.colorScheme.surface.withValues(alpha: 0.0),
                        Get.theme.colorScheme.surface.withValues(alpha: 0.9),
                      ],
                      stops: const [0.4, 1.0],
                    ),
                  ),
                ),
              ),
            
            // texto sobre a imagem
            if (title != null || subtitle != null)
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (title != null)
                      Text(
                        title!,
                        style: Get.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Get.theme.colorScheme.onSurface,
                          fontSize: 18,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    if (title != null && subtitle != null)
                      SizedBox(height: AppSpacing.sm / 1.5),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: Get.textTheme.bodyMedium?.copyWith(
                          color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.8),
                          fontSize: 14,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Constrói imagem (suporta assets locais e URLs remotas).
  Widget _buildImage() {
    // TODO: Temporariamente usando imagens de onboarding
    // Substituir por imagens reais de banners quando disponíveis
    if (imageUrl!.startsWith('lib/assets/')) {
      return Image.asset(imageUrl!, fit: BoxFit.cover);
    } else {
      return AbelyImage(imageUrl: imageUrl!, fit: BoxFit.cover, borderRadius: 0);
    }
  }
}
