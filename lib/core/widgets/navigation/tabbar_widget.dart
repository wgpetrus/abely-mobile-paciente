import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Barra de abas padronizada com underline.
///
/// Exibe abas horizontais com linha contínua embaixo.
/// A fração da tab selecionada usa cor primary.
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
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
        // Linha contínua embaixo
        Row(
          children: List.generate(
            tabs.length,
            (index) => Expanded(
              child: Container(
                height: 2,
                color: index == currentIndex
                    ? AppColors.primary
                    : Get.theme.colorScheme.onSurface.withOpacity(0.2),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTab({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final textColor = Get.theme.colorScheme.onSurface;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: Get.textTheme.titleSmall?.copyWith(
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? textColor : textColor.withOpacity(0.6),
          ),
        ),
      ),
    );
  }
}
