import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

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
        height: 180,
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppRadius.large),
          border: Border.all(
            color: Get.theme.colorScheme.outline.withValues(alpha: 0.2),
            width: 2,
            style: BorderStyle.solid,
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
            width: 56,
            height: 56,
            child: CircularProgressIndicator(
              value: progress,
              color: Get.theme.colorScheme.primary,
              strokeWidth: 4,
              backgroundColor: Get.theme.colorScheme.primary.withValues(alpha: 0.1),
            ),
          ),
          AbelySpacer.medium(),
          Text(
            progress != null
                ? '${(progress! * 100).toInt()}%'
                : 'Enviando...',
            style: Get.textTheme.bodyMedium?.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w600,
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
          borderRadius: BorderRadius.circular(AppRadius.large),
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
          top: 12,
          right: 12,
          child: Container(
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.surface,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Get.theme.colorScheme.shadow.withValues(alpha: 0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.all(AppSpacing.sm * 1.67),
            child: Icon(
              Icons.edit_rounded,
              size: 18,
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
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon ?? Icons.cloud_upload_rounded,
              size: 40,
              color: Get.theme.colorScheme.primary,
            ),
          ),
          AbelySpacer.medium(),
          Text(
            'Toque para enviar',
            style: Get.textTheme.bodyMedium?.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}
