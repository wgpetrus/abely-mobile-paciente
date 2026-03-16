import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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
import 'package:abely/features/inner_features/consultas/details/consultationdetails_controller.dart';

/// Tela de detalhes da consulta realizada (histórico).
class ConsultationDetailsView extends StatelessWidget {
  const ConsultationDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ConsultationDetailsController());

    return Scaffold(
      backgroundColor: Get.theme.colorScheme.surface,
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
                  FontAwesomeIcons.calendarXmark,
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
                            FontAwesomeIcons.filePrescription,
                            size: 20,
                            color: Get.theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 12),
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
                  onPressed: controller.verReceita,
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
                        FontAwesomeIcons.calendarCheck,
                        size: 20,
                        color: Get.theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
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
                  onPressed: controller.avaliarConsulta,
                  fullWidth: true,
                ),
                AbelySpacer.medium(),
              ],
              AbelyButton.primary(
                text: 'Agendar Novamente',
                onPressed: controller.agendarNovamente,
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
          icon: FontAwesomeIcons.clock,
        );
      case 'concluido':
        return AbelyBadge.success(
          text: 'Concluído',
          icon: FontAwesomeIcons.check,
        );
      case 'cancelado':
        return AbelyBadge.error(
          text: 'Cancelado',
          icon: FontAwesomeIcons.xmark,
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
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  medico['nome'],
                  style: Get.textTheme.titleMedium,
                ),
                const SizedBox(height: 3),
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
              FontAwesomeIcons.calendar,
              color: Get.theme.colorScheme.primary,
            ),
          ),
          AbelyListTile(
            title: 'Horário',
            subtitle: agendamento['horario'],
            leading: Icon(
              FontAwesomeIcons.clock,
              color: Get.theme.colorScheme.primary,
            ),
          ),
          if (agendamento['tipo'] != null)
            AbelyListTile(
              title: 'Tipo',
              subtitle: agendamento['tipo'],
              leading: Icon(
                FontAwesomeIcons.notesMedical,
                color: Get.theme.colorScheme.primary,
              ),
            ),
          if (agendamento['valor'] != null)
            AbelyListTile(
              title: 'Valor',
              subtitle: 'R\$ ${agendamento['valor'].toStringAsFixed(2)}',
              leading: Icon(
                FontAwesomeIcons.moneyBill,
                color: Get.theme.colorScheme.primary,
              ),
            ),
          if (agendamento['formaPagamento'] != null)
            AbelyListTile(
              title: 'Forma de Pagamento',
              subtitle: agendamento['formaPagamento'],
              leading: Icon(
                FontAwesomeIcons.creditCard,
                color: Get.theme.colorScheme.primary,
              ),
            ),
        ],
      ),
    );
  }
}
