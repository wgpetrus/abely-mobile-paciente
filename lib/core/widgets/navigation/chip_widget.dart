import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
              size: 18,
              color: isSelected
                  ? Get.theme.colorScheme.onPrimary
                  : Get.theme.colorScheme.onSurface,
            )
          : null,
      backgroundColor: Get.theme.colorScheme.surface,
      selectedColor: Get.theme.colorScheme.primary,
      checkmarkColor: Get.theme.colorScheme.onPrimary,
      labelStyle: Get.textTheme.bodyMedium?.copyWith(
        color: isSelected
            ? Get.theme.colorScheme.onPrimary
            : Get.theme.colorScheme.onSurface,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected
              ? Get.theme.colorScheme.primary
              : Get.theme.dividerColor,
          width: 1,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }
}
