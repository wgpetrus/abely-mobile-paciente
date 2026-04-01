import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:intl/intl.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/container_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/lists/listtile_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/widgets/badge_widget.dart';
import 'package:abely/features/core_features/agendamentos/consultas/detalhes/detalhes_consulta_controller.dart';

/// Tela de detalhes da consulta realizada (histórico).
class DetalhesConsultaView extends StatelessWidget {
  const DetalhesConsultaView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DetalhesConsultaController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Detalhes da Consulta',
        showBackButton: true,
      ),
      body: Obx(() {
        if (controller.carregando.value) {
          return AbelyLoading.fullScreen();
        }

        final agendamento = controller.agendamento.value;
        final medico = controller.medico.value;

        if (agendamento == null || medico == null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  FluentIcons.calendar_cancel_24_regular,
                  size: 64,
                  color: Get.theme.colorScheme.outline,
                ),
                AbelySpacer.medium(),
                Text(
                  'Agendamento não encontrado',
                  style: Get.textTheme.titleMedium,
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStatusBadge(agendamento['status']),
              AbelySpacer.medium(),
              _buildDoctorCard(medico),
              AbelySpacer.large(),
              AbelyTitle(text: 'Informações da Consulta'),
              AbelySpacer.small(),
              _buildAppointmentInfo(agendamento),
              AbelySpacer.large(),
              if (agendamento['observacoes'] != null &&
                  agendamento['observacoes'].toString().isNotEmpty) ...[
                AbelyTitle(text: 'Observações'),
                AbelySpacer.small(),
                AbelyContainer(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    agendamento['observacoes'],
                    style: Get.textTheme.bodyMedium,
                  ),
                ),
                AbelySpacer.large(),
              ],
              if (agendamento['prescricao'] != null &&
                  agendamento['prescricao'].toString().isNotEmpty) ...[
                AbelyTitle(text: 'Prescrição'),
                AbelySpacer.small(),
                AbelyContainer(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            FluentIcons.document_text_24_regular,
                            size: 20,
                            color: Get.theme.colorScheme.primary,
                          ),
                          AbelySpacer.horizontalMedium(),
                          Expanded(
                            child: Text(
                              agendamento['prescricao'],
                              style: Get.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                AbelySpacer.medium(),
                AbelyButton.secondary(
                  text: 'Ver Receita',
                  onPressed: controller.ver_receita,
                  fullWidth: true,
                ),
                AbelySpacer.large(),
              ],
              if (agendamento['proximaConsulta'] != null) ...[
                AbelyTitle(text: 'Próxima Consulta Sugerida'),
                AbelySpacer.small(),
                AbelyContainer(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(
                        FluentIcons.calendar_checkmark_24_regular,
                        size: 20,
                        color: Get.theme.colorScheme.primary,
                      ),
                      AbelySpacer.horizontalMedium(),
                      Text(
                        DateFormat('dd/MM/yyyy', 'pt_BR')
                            .format(agendamento['proximaConsulta']),
                        style: Get.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                AbelySpacer.large(),
              ],
              if (agendamento['status'] == 'concluido' && 
                  (agendamento['avaliado'] == null || !agendamento['avaliado'])) ...[
                AbelyButton.secondary(
                  text: 'Avaliar Consulta',
                  onPressed: controller.avaliar_consulta,
                  fullWidth: true,
                ),
                AbelySpacer.medium(),
              ],
              AbelyButton.primary(
                text: 'Agendar Novamente',
                onPressed: controller.agendar_novamente,
                fullWidth: true,
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildStatusBadge(String status) {
    switch (status) {
      case 'agendado':
        return AbelyBadge.info(
          text: 'Agendado',
          icon: FluentIcons.clock_24_regular,
        );
      case 'concluido':
        return AbelyBadge.success(
          text: 'Concluído',
          icon: FluentIcons.checkmark_24_regular,
        );
      case 'cancelado':
        return AbelyBadge.error(
          text: 'Cancelado',
          icon: FluentIcons.dismiss_24_regular,
        );
      default:
        return AbelyBadge.info(text: status);
    }
  }

  Widget _buildDoctorCard(Map<String, dynamic> medico) {
    return AbelyCard(
      hasShadow: true,
      child: Row(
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
        ],
      ),
    );
  }

  Widget _buildAppointmentInfo(Map<String, dynamic> agendamento) {
    final dateFormat = DateFormat('dd/MM/yyyy', 'pt_BR');
    final data = dateFormat.format(agendamento['data']);

    return AbelyCard(
      hasShadow: true,
      child: Column(
        children: [
          AbelyListTile(
            title: 'Data da Consulta',
            subtitle: data,
            leading: Icon(
              FluentIcons.calendar_24_regular,
              color: Get.theme.colorScheme.primary,
            ),
          ),
          AbelyListTile(
            title: 'Horário',
            subtitle: agendamento['horario'],
            leading: Icon(
              FluentIcons.clock_24_regular,
              color: Get.theme.colorScheme.primary,
            ),
          ),
          if (agendamento['tipo'] != null)
            AbelyListTile(
              title: 'Tipo',
              subtitle: agendamento['tipo'],
              leading: Icon(
                FluentIcons.clipboard_pulse_24_regular,
                color: Get.theme.colorScheme.primary,
              ),
            ),
          if (agendamento['valor'] != null)
            AbelyListTile(
              title: 'Valor',
              subtitle: 'R\$ ${agendamento['valor'].toStringAsFixed(2)}',
              leading: Icon(
                FluentIcons.money_24_regular,
                color: Get.theme.colorScheme.primary,
              ),
            ),
          if (agendamento['formaPagamento'] != null)
            AbelyListTile(
              title: 'Forma de Pagamento',
              subtitle: agendamento['formaPagamento'],
              leading: Icon(
                FluentIcons.payment_24_regular,
                color: Get.theme.colorScheme.primary,
              ),
            ),
        ],
      ),
    );
  }
}
