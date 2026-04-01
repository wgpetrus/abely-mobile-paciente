import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/widgets/badge_widget.dart';
import 'package:intl/intl.dart';
import 'cancelar_agendamento_controller.dart';

/// Tela dedicada para cancelamento de agendamento.
class CancelarAgendamentoView extends StatelessWidget {
  const CancelarAgendamentoView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CancelarAgendamentoController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Cancelar Agendamento',
        showBackButton: true,
      ),
      body: Obx(() {
        final agendamento = controller.agendamento.value;
        final medico = controller.medico.value;

        if (agendamento == null || medico == null) {
          return Center(child: CircularProgressIndicator());
        }

        return Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AbelyTitle(text: 'Tem certeza que deseja cancelar este agendamento?'),
              AbelySpacer.large(),
              
              // Card informativo sobre reembolso automático
              AbelyCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Get.theme.colorScheme.primary,
                      size: 24,
                    ),
                    AbelySpacer.horizontalMedium(),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Reembolso Automático',
                            style: Get.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Get.theme.colorScheme.primary,
                            ),
                          ),
                          AbelySpacer.small(),
                          Text(
                            'Ao cancelar esta consulta, o reembolso será processado automaticamente em até 5 dias úteis.',
                            style: Get.textTheme.bodyMedium?.copyWith(
                              color: Get.theme.colorScheme.onSurface.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              AbelySpacer.large(),
              
              _buildAppointmentCard(agendamento, medico),
              AbelySpacer.xlarge(),
              Spacer(),
              Row(
                children: [
                  Expanded(
                    child: AbelyButton.secondary(
                      text: 'Não, manter',
                      onPressed: () => Get.back(),
                    ),
                  ),
                  AbelySpacer.horizontalMedium(),
                  Expanded(
                    child: Obx(() => AbelyButton.primary(
                          text: 'Sim, cancelar',
                          onPressed: () => controller.cancelar_agendamento(context),
                          isLoading: controller.carregando.value,
                        )),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
  Widget _buildAppointmentCard(Map<String, dynamic> agendamento, Map<String, dynamic> medico) {
    return AbelyCard(
      hasShadow: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AbelyAvatar.large(
                imageUrl: medico['imagemUrl'],
                name: medico['nome'],
              ),
              AbelySpacer.horizontalMedium(),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medico['nome'],
                      style: Get.textTheme.titleMedium,
                    ),
                    AbelySpacer.small(),
                    Text(
                      medico['especialidade'],
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: Get.theme.colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
              ),
              AbelyBadge.info(text: agendamento['status']),
            ],
          ),
          AbelySpacer.medium(),
          _buildInfoRow('Data', DateFormat('dd/MM/yyyy').format(agendamento['data'])),
          AbelySpacer.small(),
          _buildInfoRow('Horário', agendamento['horario']),
          if (agendamento['observacoes'] != null && agendamento['observacoes'].isNotEmpty) ...[
            AbelySpacer.small(),
            _buildInfoRow('Observações', agendamento['observacoes']),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            '$label:',
            style: Get.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: Get.textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}