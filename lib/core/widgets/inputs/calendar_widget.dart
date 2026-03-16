import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Calendário para seleção de data.
///
/// Exemplo:
/// ```dart
/// AbelyCalendar(
///   selectedDate: dataSelecionada,
///   availableDates: datasDisponiveis,
///   onDateSelected: (date) => setState(() => dataSelecionada = date),
/// )
/// ```
class AbelyCalendar extends StatelessWidget {
  final DateTime? selectedDate;
  final List<DateTime>? availableDates;
  final void Function(DateTime) onDateSelected;

  const AbelyCalendar({
    super.key,
    this.selectedDate,
    this.availableDates,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    // determina a data inicial: selectedDate, primeira disponível, ou hoje
    final initialDate = selectedDate ??
        (availableDates != null && availableDates!.isNotEmpty
            ? availableDates!.first
            : DateTime.now());

    return CalendarDatePicker(
      initialDate: initialDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      currentDate: selectedDate,
      onDateChanged: onDateSelected,
      selectableDayPredicate: (date) {
        if (availableDates == null || availableDates!.isEmpty) {
          return true;
        }
        return availableDates!.any((availableDate) =>
            availableDate.year == date.year &&
            availableDate.month == date.month &&
            availableDate.day == date.day);
      },
    );
  }

  /// Exibe o calendário em um dialog.
  static Future<DateTime?> show(
    BuildContext context, {
    DateTime? selectedDate,
    List<DateTime>? availableDates,
  }) async {
    return showDialog<DateTime>(
      context: context,
      builder: (context) {
        DateTime? tempSelectedDate = selectedDate;

        return AlertDialog(
          title: Text(
            'Selecione a data',
            style: Get.textTheme.titleLarge?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: AbelyCalendar(
              selectedDate: selectedDate,
              availableDates: availableDates,
              onDateSelected: (date) {
                tempSelectedDate = date;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Cancelar',
                style: Get.textTheme.labelLarge?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(tempSelectedDate),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Confirmar',
                style: Get.textTheme.labelLarge?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          contentPadding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
          actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        );
      },
    );
  }
}
