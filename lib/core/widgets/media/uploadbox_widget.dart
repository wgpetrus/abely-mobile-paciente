import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Caixa de upload de imagem/documento com indicador de progresso.
///
/// Exemplo:
/// ```dart
/// AbelyUploadBox(
///   imageUrl: urlDaImagem,
///   onTap: () => selecionarImagem(),
///   isUploading: controller.isUploading.value,
///   progress: controller.uploadProgress.value,
/// )
/// ```
class AbelyUploadBox extends StatelessWidget {
  final String? imageUrl;
  final VoidCallback onTap;
  final bool isUploading;
  final double? progress;
  final IconData? icon;

  const AbelyUploadBox({
    super.key,
    this.imageUrl,
    required this.onTap,
    this.isUploading = false,
    this.progress,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isUploading ? null : onTap,
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Get.theme.colorScheme.outline.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: isUploading
            ? _buildUploadingState()
            : imageUrl != null && imageUrl!.isNotEmpty
                ? _buildImageState()
                : _buildEmptyState(),
      ),
    );
  }

  Widget _buildUploadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(
              value: progress,
              color: Get.theme.colorScheme.primary,
              strokeWidth: 3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            progress != null
                ? '${(progress! * 100).toInt()}%'
                : 'Enviando...',
            style: Get.textTheme.bodyMedium?.copyWith(
              color: Get.theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageState() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            imageUrl!,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return _buildEmptyState();
            },
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: Container(
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.surface.withOpacity(0.9),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(8),
            child: Icon(
              Icons.edit,
              size: 20,
              color: Get.theme.colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon ?? Icons.cloud_upload_outlined,
            size: 48,
            color: Get.theme.colorScheme.primary.withOpacity(0.5),
          ),
          const SizedBox(height: 12),
          Text(
            'Toque para enviar',
            style: Get.textTheme.bodyMedium?.copyWith(
              color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }
}
