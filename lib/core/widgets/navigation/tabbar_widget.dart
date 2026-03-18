import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Barra de abas padronizada.
///
/// Exibe abas horizontais com destaque para a aba selecionada.
///
/// Exemplo:
/// ```dart
/// AbelyTabBar(
///   tabs: ['Agendados', 'Concluídos', 'Cancelados'],
///   currentIndex: 0,
///   onTap: (index) {
///     // Trocar para a aba selecionada
///   },
/// )
/// ```
class AbelyTabBar extends StatelessWidget {
  final List<String> tabs;
  final int currentIndex;
  final void Function(int) onTap;

  const AbelyTabBar({
    super.key,
    required this.tabs,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: Get.theme.dividerColor,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: List.generate(
          tabs.length,
          (index) => Expanded(
            child: _buildTab(
              label: tabs[index],
              isSelected: index == currentIndex,
              onTap: () => onTap(index),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTab({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md * 1.17),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected
                  ? Get.theme.colorScheme.primary
                  : Get.theme.colorScheme.surface,
              width: 3,
            ),
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: Get.textTheme.titleSmall?.copyWith(
            fontSize: 15,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            letterSpacing: 0.2,
            color: isSelected
                ? Get.theme.colorScheme.primary
                : Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ),
    );
  }
}
