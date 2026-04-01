import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/inputs/calendar_widget.dart';
import 'package:abely/core/mocks/mock_data.dart';
import '../agendar_consulta_controller.dart';

/// Sub-página 1: Seleção de data para agendamento.
class SelecionarDataPage extends StatelessWidget {
  const SelecionarDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AgendarConsultaController>();

    return Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AbelyTitle(text: 'Selecione a data'),
          AbelySpacer.medium(),
          Expanded(
            child: AbelyCalendar(
              selectedDate: controller.data_selecionada.value,
              availableDates: MockData.datas_disponiveis,
              onDateSelected: controller.selecionar_data,
            ),
          ),
          AbelySpacer.large(),
          Obx(() => AbelyButton.primary(
                text: 'Continuar',
                onPressed: controller.data_selecionada.value != null
                    ? controller.proxima_pagina
                    : null,
                fullWidth: true,
              )),
        ],
      ),
    );
  }
}