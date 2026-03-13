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
            style: Get.textTheme.titleLarge,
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
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(tempSelectedDate),
              child: const Text('Confirmar'),
            ),
          ],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        );
      },
    );
  }
}
