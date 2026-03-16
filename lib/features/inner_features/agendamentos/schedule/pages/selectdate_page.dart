import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/inputs/calendar_widget.dart';
import 'package:abely/core/mocks/mock_data.dart';
import '../../schedule/../schedule/scheduleappointment_controller.dart';

/// Sub-página 1: Seleção de data para agendamento.
class SelectDatePage extends StatelessWidget {
  const SelectDatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ScheduleAppointmentController>();

    return Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AbelyTitle(text: 'Selecione a data'),
          AbelySpacer.medium(),
          Expanded(
            child: AbelyCalendar(
              selectedDate: controller.dataSelecionada.value,
              availableDates: MockData.datasDisponiveis,
              onDateSelected: controller.selecionarData,
            ),
          ),
          AbelySpacer.large(),
          Obx(() => AbelyButton.primary(
                text: 'Continuar',
                onPressed: controller.dataSelecionada.value != null
                    ? controller.proximaPagina
                    : null,
                fullWidth: true,
              )),
        ],
      ),
    );
  }
}