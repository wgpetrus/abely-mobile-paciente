import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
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
                child: AbelyImage(
                  imageUrl: imageUrl!,
                  fit: BoxFit.cover,
                  borderRadius: 0,
                ),
              )
            else
              Positioned.fill(
                child: Container(
                  color: Get.theme.colorScheme.primaryContainer,
                  child: Icon(
                    Icons.image,
                    size: 64,
                    color: Get.theme.colorScheme.primary.withOpacity(0.3),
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
                        Colors.transparent,
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
              ),
            
            // texto sobre a imagem
            if (title != null || subtitle != null)
              Positioned(
                left: 12,
                right: 12,
                bottom: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (title != null)
                      Text(
                        title!,
                        style: Get.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    if (title != null && subtitle != null)
                      const SizedBox(height: 3),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: Get.textTheme.bodySmall?.copyWith(
                          color: Colors.white.withOpacity(0.9),
                        ),
                        maxLines: 1,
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
}
