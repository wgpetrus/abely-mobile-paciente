import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Grupo de botões para seleção única (radio-style).
///
/// O item selecionado fica com fundo primary (magenta) e texto branco.
/// Itens não selecionados ficam com fundo transparente, borda e texto normal.
///
/// Exemplo:
/// ```dart
/// AbelyButtonGroup(
///   items: ['Diário', 'Semanal', 'Mensal'],
///   selectedIndex: 0,
///   onChanged: (index) => controller.mudarPeriodo(index),
/// )
/// ```
class AbelyButtonGroup extends StatelessWidget {
  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final double? height;

  const AbelyButtonGroup({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onChanged,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final buttonHeight = height ?? 48.0;

    return Container(
      height: buttonHeight,
      decoration: BoxDecoration(
        border: Border.all(
          color: Get.theme.colorScheme.outline.withValues(alpha: 0.5),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(AppRadius.medium),
      ),
      child: Row(
        children: List.generate(items.length, (index) {
          final isSelected = index == selectedIndex;
          final isFirst = index == 0;
          final isLast = index == items.length - 1;

          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(index),
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.horizontal(
                    left: isFirst ? Radius.circular(AppRadius.medium - 1) : Radius.zero,
                    right: isLast ? Radius.circular(AppRadius.medium - 1) : Radius.zero,
                  ),
                  border: index > 0
                      ? Border(
                          left: BorderSide(
                            color: Get.theme.colorScheme.outline.withValues(alpha: 0.5),
                            width: 1,
                          ),
                        )
                      : null,
                ),
                alignment: Alignment.center,
                child: Text(
                  items[index],
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: isSelected ? Colors.white : Get.theme.colorScheme.onSurface,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
