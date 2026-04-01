import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/cards/appointment_widget.dart';
import 'package:abely/core/widgets/lists/emptystate_widget.dart';
import 'package:abely/core/widgets/navigation/tabbar_widget.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/features/inner_features/configuracoes/notificacoes/notificacoes_view.dart';
import 'package:abely/features/inner_features/home/tabs/agendamentos_controller.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';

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
                currentIndex: controller.aba_atual.value,
                onTap: controller.mudar_aba,
              ),
            ),

            AbelySpacer.medium(),

            // lista de agendamentos
            Expanded(
              child: controller.agendamentos_exibidos.isEmpty
                  ? _buildEmptyState()
                  : ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemCount: controller.agendamentos_exibidos.length,
                      separatorBuilder: (context, index) =>
                          AbelySpacer.medium(),
                      itemBuilder: (context, index) {
                        final agendamento =
                            controller.agendamentos_exibidos[index];
                        final medico = controller
                            .obter_medico_do_agendamento(agendamento['medicoId']);

                        if (medico == null) return const SizedBox.shrink();

                        return AbelyAppointmentCard(
                          doctorName: medico['nome'],
                          doctorSpecialty: medico['especialidade'],
                          doctorImageUrl: medico['imagemUrl'],
                          date: agendamento['data'],
                          time: agendamento['horario'],
                          status: agendamento['status'],
                          onTap: () => controller
                              .navegar_para_detalhes(agendamento['id']),
                          onCancelTap: agendamento['status'] == 'agendado'
                              ? () => controller.navegar_para_cancelar(agendamento['id'])
                              : null,
                          onRescheduleTap: agendamento['status'] == 'agendado'
                              ? () => controller
                                  .navegar_para_reagendar(agendamento['id'])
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
    switch (controller.aba_atual.value) {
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
    final contagem_nao_lidas = MockData.get_contagem_notificacoes_nao_lidas();
    
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          icon: const Icon(FluentIcons.alert_24_regular),
          color: Get.theme.colorScheme.onPrimary,
          onPressed: () => Get.to(() => const NotificacoesView()),
        ),
        if (contagem_nao_lidas > 0)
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
                contagem_nao_lidas > 99 ? '99+' : contagem_nao_lidas.toString(),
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
