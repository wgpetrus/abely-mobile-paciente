import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Widget de paginação padronizado com indicadores de página.
///
/// Exibe setas de navegação (Back/Next) e indicadores visuais (dots)
/// da página atual e total de páginas.
class AbelyPagination extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final void Function(int)? onPageTap;

  const AbelyPagination({
    super.key,
    required this.currentPage,
    required this.totalPages,
    this.onPrevious,
    this.onNext,
    this.onPageTap,
  });

  @override
  Widget build(BuildContext context) {
    final canGoPrevious = currentPage > 0;
    final canGoNext = currentPage < totalPages - 1;
    final textColor = Get.theme.colorScheme.onSurface;
    final disabledColor = Get.theme.colorScheme.onSurface.withOpacity(0.3);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Botão Back
        GestureDetector(
          onTap: canGoPrevious ? onPrevious : null,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                FluentIcons.chevron_left_24_regular,
                color: canGoPrevious ? textColor : disabledColor,
                size: 24,
              ),
              AbelySpacer.horizontalSmall(),
              Text(
                'Back',
                style: Get.textTheme.bodyLarge?.copyWith(
                  color: canGoPrevious ? textColor : disabledColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        AbelySpacer.horizontalLarge(),

        // Indicadores de página (dots)
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            totalPages,
            (index) => GestureDetector(
              onTap: onPageTap != null ? () => onPageTap!(index) : null,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index == currentPage
                      ? AppColors.primary
                      : Get.theme.colorScheme.onSurface.withOpacity(0.2),
                ),
              ),
            ),
          ),
        ),

        AbelySpacer.horizontalLarge(),

        // Botão Next
        GestureDetector(
          onTap: canGoNext ? onNext : null,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Next',
                style: Get.textTheme.bodyLarge?.copyWith(
                  color: canGoNext ? textColor : disabledColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              AbelySpacer.horizontalSmall(),
              Icon(
                FluentIcons.chevron_right_24_regular,
                color: canGoNext ? textColor : disabledColor,
                size: 24,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
