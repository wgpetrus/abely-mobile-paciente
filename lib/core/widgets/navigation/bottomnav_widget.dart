import 'package:abely/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Item de navegação para AbelyBottomNav.
class NavigationItem {
  final IconData icon;
  final String label;

  const NavigationItem({
    required this.icon,
    required this.label,
  });
}

/// Barra de navegação inferior padronizada com ícones circulares.
///
/// Design: Ícone dentro de círculo + label embaixo
/// - Item selecionado: círculo com fundo primary + ícone branco
/// - Item não selecionado: círculo transparente + ícone cinza
///
/// Exemplo:
/// ```dart
/// AbelyBottomNav(
///   currentIndex: 0,
///   items: [
///     NavigationItem(icon: FluentIcons.home_24_regular, label: 'Início'),
///     NavigationItem(icon: FluentIcons.doctor_24_regular, label: 'Profissionais'),
///     NavigationItem(icon: FluentIcons.calendar_24_regular, label: 'Agendamentos'),
///     NavigationItem(icon: FluentIcons.heart_24_regular, label: 'Favoritos'),
///     NavigationItem(icon: FluentIcons.person_24_regular, label: 'Perfil'),
///   ],
///   onTap: (index) => controller.mudarTab(index),
/// )
/// ```
class AbelyBottomNav extends StatelessWidget {
  final int currentIndex;
  final List<NavigationItem> items;
  final void Function(int) onTap;

  const AbelyBottomNav({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Get.isDarkMode ? AppColors.surfaceDark : AppColors.neutralWhite,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
            items.length,
            (index) => _buildNavItem(
              item: items[index],
              isSelected: currentIndex == index,
              onTap: () => onTap(index),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required NavigationItem item,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: AppSpacing.xs,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Círculo com ícone
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected
                    ? Get.theme.colorScheme.primary
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                item.icon,
                size: 24,
                color: isSelected
                    ? AppColors.neutralWhite
                    : (Get.isDarkMode
                        ? AppColors.neutralMuted
                        : AppColors.neutralNormal),
              ),
            ),
            SizedBox(height: 2),
            // Label
            Text(
              item.label,
              style: Get.textTheme.labelSmall?.copyWith(
                color: isSelected
                    ? Get.theme.colorScheme.primary
                    : (Get.isDarkMode
                        ? AppColors.neutralMuted
                        : AppColors.neutralNormal),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
