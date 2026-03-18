import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/cards/appointment_widget.dart';
import 'package:abely/core/widgets/lists/emptystate_widget.dart';
import 'package:abely/core/widgets/navigation/tabbar_widget.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/features/inner_features/configuracoes/notifications/notifications_view.dart';
import 'package:abely/features/inner_features/home/tabs/agendamentos_controller.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Aba Agendamentos da tela principal.
class AgendamentosTab extends StatelessWidget {
  const AgendamentosTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AgendamentosController>();

    return Obx(
      () {
        if (controller.carregando.value) {
          return AbelyLoading.fullScreen();
        }

        return Column(
          children: [
            AbelyAppBar.withActions(
              title: 'Agendamentos',
              showBackButton: false,
              actions: [_buildNotificationIcon()],
            ),

            AbelySpacer.medium(),

            // barra de abas
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: AbelyTabBar(
                tabs: controller.abas,
                currentIndex: controller.abaAtual.value,
                onTap: controller.mudarAba,
              ),
            ),

            AbelySpacer.medium(),

            // lista de agendamentos
            Expanded(
              child: controller.agendamentosExibidos.isEmpty
                  ? _buildEmptyState()
                  : ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemCount: controller.agendamentosExibidos.length,
                      separatorBuilder: (context, index) =>
                          AbelySpacer.medium(),
                      itemBuilder: (context, index) {
                        final agendamento =
                            controller.agendamentosExibidos[index];
                        final medico = controller
                            .getMedicoDoAgendamento(agendamento['medicoId']);

                        if (medico == null) return const SizedBox.shrink();

                        return AbelyAppointmentCard(
                          doctorName: medico['nome'],
                          doctorSpecialty: medico['especialidade'],
                          doctorImageUrl: medico['imagemUrl'],
                          date: agendamento['data'],
                          time: agendamento['horario'],
                          status: agendamento['status'],
                          onTap: () => controller
                              .navegarParaDetalhes(agendamento['id']),
                          onCancelTap: agendamento['status'] == 'agendado'
                              ? () => controller.navegarParaCancelar(agendamento['id'])
                              : null,
                          onRescheduleTap: agendamento['status'] == 'agendado'
                              ? () => controller
                                  .navegarParaReagendar(agendamento['id'])
                              : null,
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  /// Constrói estado vazio contextual por aba.
  Widget _buildEmptyState() {
    final controller = Get.find<AgendamentosController>();
    switch (controller.abaAtual.value) {
      case 0: // Próximos
        return AbelyEmptyState(
          icon: FluentIcons.calendar_checkmark_24_regular,
          message: 'Nenhum agendamento próximo',
          actionText: 'Agendar consulta',
          onActionTap: () {
            // navegar para agendamento (futura implementação)
          },
        );
      case 1: // Histórico
        return AbelyEmptyState(
          icon: FluentIcons.history_24_regular,
          message: 'Nenhuma consulta realizada ainda',
        );
      case 2: // Cancelados
        return AbelyEmptyState(
          icon: FluentIcons.prohibited_24_regular,
          message: 'Nenhum agendamento cancelado',
        );
      default:
        return const SizedBox.shrink();
    }
  }

  /// Constrói ícone de notificações com badge de contagem.
  Widget _buildNotificationIcon() {
    final contagemNaoLidas = MockData.getContagemNotificacoesNaoLidas();
    
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          icon: const Icon(FluentIcons.alert_24_regular),
          color: Get.theme.colorScheme.onPrimary,
          onPressed: () => Get.to(() => const NotificationsView()),
        ),
        if (contagemNaoLidas > 0)
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.error,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(
                minWidth: 18,
                minHeight: 18,
              ),
              child: Text(
                contagemNaoLidas > 99 ? '99+' : contagemNaoLidas.toString(),
                style: Get.textTheme.bodySmall?.copyWith(
                  color: Get.theme.colorScheme.onError,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}
