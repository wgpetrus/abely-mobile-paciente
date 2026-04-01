import 'package:abely/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Item do grid de ícones.
class IconGridItem {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const IconGridItem({
    required this.icon,
    required this.label,
    this.onTap,
  });
}

/// Widget reutilizável para listas horizontais de ícones circulares.
///
/// Possui 2 variações:
/// - Navegação: ícones clicáveis para navegação
/// - Filtro: ícones selecionáveis (apenas um por vez)
///
/// IMPORTANTE: Títulos de seções devem ser adicionados na Home, não no widget.
class AbelyIconGrid extends StatelessWidget {
  final List<IconGridItem> items;
  final bool isFilterMode;
  final int? selectedIndex;
  final ValueChanged<int>? onSelected;

  const AbelyIconGrid._({
    required this.items,
    required this.isFilterMode,
    this.selectedIndex,
    this.onSelected,
  });

  /// Variação para navegação (ícones clicáveis).
  factory AbelyIconGrid.navigation({
    required List<IconGridItem> items,
  }) {
    return AbelyIconGrid._(
      items: items,
      isFilterMode: false,
    );
  }

  /// Variação para filtro (ícones selecionáveis).
  factory AbelyIconGrid.filter({
    required List<IconGridItem> items,
    int? selectedIndex,
    ValueChanged<int>? onSelected,
  }) {
    return AbelyIconGrid._(
      items: items,
      isFilterMode: true,
      selectedIndex: selectedIndex,
      onSelected: onSelected,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
        clipBehavior: Clip.none,
        itemCount: items.length,
        separatorBuilder: (context, index) =>
            AbelySpacer.horizontalLarge(),
        itemBuilder: (context, index) {
          final item = items[index];
          final isSelected = isFilterMode && selectedIndex == index;

          return _buildIconItem(
            item: item,
            index: index,
            isSelected: isSelected,
          );
        },
      ),
    );
  }

  Widget _buildIconItem({
    required IconGridItem item,
    required int index,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        if (isFilterMode) {
          onSelected?.call(index);
        } else {
          item.onTap?.call();
        }
      },
      child: SizedBox(
        width: 70,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? Get.theme.colorScheme.primary
                    : (Get.isDarkMode
                        ? AppColors.surfaceDark
                        : AppColors.neutralWhite),
                border: isSelected
                    ? Border.all(
                        color: Get.theme.colorScheme.primary,
                        width: 2,
                      )
                    : null,
              ),
              child: Icon(
                item.icon,
                size: 32,
                color: isSelected
                    ? AppColors.neutralWhite
                    : Get.theme.colorScheme.primary,
              ),
            ),
            AbelySpacer.small(),
            Text(
              item.label,
              style: Get.textTheme.bodyMedium?.copyWith(
                color: Get.isDarkMode
                    ? AppColors.neutralWhite
                    : AppColors.neutralLoud,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
