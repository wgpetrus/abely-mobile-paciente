import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/inputs/timeslot_widget.dart';
import '../../agendar/agendar_consulta_controller.dart';

/// Sub-página 2: Seleção de novo horário para reagendamento.
class ReagendarSelecionarHoraPage extends StatelessWidget {
  const ReagendarSelecionarHoraPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AgendarConsultaController>();

    return Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AbelyTitle(text: 'Selecione o novo horário'),
          AbelySpacer.medium(),
          Expanded(
            child: Obx(() {
              if (controller.carregando.value) {
                return Center(child: AbelyLoading.inline());
              }

              return SingleChildScrollView(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: controller.horarios_disponiveis.map((horario) {
                    return Obx(() => AbelyTimeSlot(
                          time: horario,
                          isSelected: controller.horario_selecionado.value == horario,
                          isAvailable: true,
                          onTap: () => controller.selecionar_horario(horario),
                        ));
                  }).toList(),
                ),
              );
            }),
          ),
          AbelySpacer.large(),
          Row(
            children: [
              Expanded(
                child: AbelyButton.secondary(
                  text: 'Voltar',
                  onPressed: controller.pagina_anterior,
                ),
              ),
              AbelySpacer.horizontalMedium(),
              Expanded(
                child: Obx(() => AbelyButton.primary(
                      text: 'Continuar',
                      onPressed: controller.horario_selecionado.value.isNotEmpty
                          ? controller.proxima_pagina
                          : null,
                    )),
              ),
            ],
          ),
        ],
      ),
    );
  }
}