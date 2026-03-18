import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Chip de filtro padronizado.
///
/// Exibe estado visual diferenciado quando selecionado.
/// Pode incluir ícone opcional.
///
/// Exemplo:
/// ```dart
/// AbelyChip(
///   label: 'Todos',
///   isSelected: true,
///   onTap: () {
///     // Aplicar filtro
///   },
/// )
///
/// AbelyChip(
///   label: 'Terapeutas',
///   icon: Icons.psychology,
///   isSelected: false,
///   onTap: () {
///     // Aplicar filtro
///   },
/// )
/// ```
class AbelyChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;
  final IconData? icon;

  const AbelyChip({
    super.key,
    required this.label,
    required this.isSelected,
    this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: onTap != null ? (_) => onTap!() : null,
      avatar: icon != null
          ? Icon(
              icon,
              size: 16,
              color: isSelected
                  ? Get.theme.colorScheme.onPrimary
                  : Get.theme.colorScheme.onSurface.withValues(alpha: 0.7),
            )
          : null,
      backgroundColor: Get.theme.colorScheme.surface,
      selectedColor: Get.theme.colorScheme.primary,
      checkmarkColor: Get.theme.colorScheme.onPrimary,
      labelStyle: Get.textTheme.bodyMedium?.copyWith(
        fontSize: 14,
        color: isSelected
            ? Get.theme.colorScheme.onPrimary
            : Get.theme.colorScheme.onSurface,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
        letterSpacing: 0.2,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.medium),
        side: BorderSide(
          color: isSelected
              ? Get.theme.colorScheme.primary
              : Get.theme.colorScheme.outline.withValues(alpha: 0.3),
          width: isSelected ? 1.5 : 1,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      elevation: isSelected ? 2 : 0,
      shadowColor: isSelected 
          ? Get.theme.colorScheme.primary.withValues(alpha: 0.3)
          : null,
    );
  }
}
