import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/inputs/timeslot_widget.dart';
import '../../schedule/../schedule/scheduleappointment_controller.dart';

/// Sub-página 2: Seleção de novo horário para reagendamento.
class RescheduleSelectTimePage extends StatelessWidget {
  const RescheduleSelectTimePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ScheduleAppointmentController>();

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
                  children: controller.horariosDisponiveis.map((horario) {
                    return Obx(() => AbelyTimeSlot(
                          time: horario,
                          isSelected: controller.horarioSelecionado.value == horario,
                          isAvailable: true,
                          onTap: () => controller.selecionarHorario(horario),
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
                  onPressed: controller.paginaAnterior,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Obx(() => AbelyButton.primary(
                      text: 'Continuar',
                      onPressed: controller.horarioSelecionado.value.isNotEmpty
                          ? controller.proximaPagina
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