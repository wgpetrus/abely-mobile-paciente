import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Item de lista de seleção de idioma com flag e checkmark.
///
/// Widget padronizado para seleção de idioma na tela de configuração inicial.
/// Exibe flag circular, nome do idioma, nome nativo e indicador de seleção.
class AbelyLanguageSelector extends StatelessWidget {
  final String language;
  final String nativeName;
  final String flagPath;
  final bool isSelected;
  final VoidCallback? onTap;

  const AbelyLanguageSelector({
    super.key,
    required this.language,
    required this.nativeName,
    required this.flagPath,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 72,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: Get.isDarkMode ? AppColors.surfaceDark : AppColors.neutralWhite,
          borderRadius: BorderRadius.circular(AppRadius.medium),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : Get.isDarkMode
                    ? AppColors.borderLine.withValues(alpha: 0.2)
                    : AppColors.borderLine,
            width: isSelected ? 1 : 1,
          ),
        ),
        child: Row(
          children: [
            // Flag circular
            ClipOval(
              child: Image.asset(
                flagPath,
                width: 36,
                height: 36,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.borderLine,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      FluentIcons.globe_24_regular,
                      color: AppColors.neutralMuted,
                      size: 24,
                    ),
                  );
                },
              ),
            ),
            AbelySpacer.horizontalMedium(),
            // Nome do idioma
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    language,
                    style: Get.textTheme.titleMedium?.copyWith(
                      color: Get.isDarkMode
                          ? AppColors.neutralWhite
                          : AppColors.neutralLoud,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  AbelySpacer.horizontalSmall(),
                  Text(
                    '($nativeName)',
                    style: Get.textTheme.bodyMedium?.copyWith(
                      color: AppColors.neutralMuted,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            AbelySpacer.horizontalMedium(),
            // Checkmark ou círculo vazio
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary400
                      : AppColors.neutralMuted.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Icon(
                      FluentIcons.checkmark_24_filled,
                      color: AppColors.neutralWhite,
                      size: 20,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

