import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Slot de horário selecionável para agendamento.
///
/// Exemplo:
/// ```dart
/// AbelyTimeSlot(
///   time: '14:00',
///   isSelected: horarioSelecionado == '14:00',
///   isAvailable: true,
///   onTap: () => setState(() => horarioSelecionado = '14:00'),
/// )
/// ```
class AbelyTimeSlot extends StatelessWidget {
  final String time;
  final bool isSelected;
  final bool isAvailable;
  final VoidCallback? onTap;

  const AbelyTimeSlot({
    super.key,
    required this.time,
    required this.isSelected,
    required this.isAvailable,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isAvailable ? onTap : null,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          border: Border.all(
            color: _getBorderColor(),
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            time,
            style: Get.textTheme.bodyLarge?.copyWith(
              color: _getTextColor(),
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    if (!isAvailable) {
      return Get.theme.colorScheme.surfaceContainerHighest.withOpacity(0.3);
    }
    if (isSelected) {
      return Get.theme.colorScheme.primaryContainer;
    }
    return Get.theme.colorScheme.surface;
  }

  Color _getBorderColor() {
    if (!isAvailable) {
      return Get.theme.colorScheme.outline.withOpacity(0.3);
    }
    if (isSelected) {
      return Get.theme.colorScheme.primary;
    }
    return Get.theme.colorScheme.outline;
  }

  Color _getTextColor() {
    if (!isAvailable) {
      return Get.theme.colorScheme.onSurface.withOpacity(0.3);
    }
    if (isSelected) {
      return Get.theme.colorScheme.onPrimaryContainer;
    }
    return Get.theme.colorScheme.onSurface;
  }
}
