import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/inputs/calendar_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/widgets/badge_widget.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:intl/intl.dart';
import '../../schedule/../schedule/scheduleappointment_controller.dart';

/// Sub-página 1: Seleção de nova data para reagendamento.
class RescheduleSelectDatePage extends StatelessWidget {
  const RescheduleSelectDatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ScheduleAppointmentController>();

    return Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Só exibe card do agendamento atual se existir
          if (controller.agendamentoAtual.value != null &&
              controller.medico.value != null) ...[
            AbelyTitle(text: 'Agendamento atual'),
            AbelySpacer.medium(),
            _buildCurrentAppointmentCard(
              controller.agendamentoAtual.value!,
              controller.medico.value!,
            ),
            AbelySpacer.large(),
          ],
          AbelyTitle(text: 'Selecione a nova data'),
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
  Widget _buildCurrentAppointmentCard(
    Map<String, dynamic> agendamento,
    Map<String, dynamic> medico,
  ) {
    final data = agendamento['data'] as DateTime;
    final horario = agendamento['horario'] as String;
    final status = agendamento['status'] as String;

    return AbelyCard(
      hasShadow: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AbelyAvatar.medium(
                imageUrl: medico['imagemUrl'],
                name: medico['nome'],
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medico['nome'],
                      style: Get.textTheme.titleMedium,
                    ),
                    SizedBox(height: 3),
                    Text(
                      medico['especialidade'],
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: Get.theme.colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
              ),
              _buildStatusBadge(status),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Icon(
                Icons.calendar_today,
                size: 16,
                color: Get.theme.colorScheme.primary,
              ),
              SizedBox(width: 6),
              Text(
                DateFormat('dd/MM/yyyy', 'pt_BR').format(data),
                style: Get.textTheme.bodyMedium,
              ),
              SizedBox(width: 12),
              Icon(
                Icons.access_time,
                size: 16,
                color: Get.theme.colorScheme.primary,
              ),
              SizedBox(width: 6),
              Text(
                horario,
                style: Get.textTheme.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    switch (status) {
      case 'agendado':
        return AbelyBadge.info(text: 'Agendado');
      case 'concluido':
        return AbelyBadge.success(text: 'Concluído');
      case 'cancelado':
        return AbelyBadge.error(text: 'Cancelado');
      default:
        return AbelyBadge.info(text: status);
    }
  }
}