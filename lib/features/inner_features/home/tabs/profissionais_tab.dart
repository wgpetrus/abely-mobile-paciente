import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/buttons/iconbutton_widget.dart';
import 'package:abely/core/widgets/cards/doctor_widget.dart';
import 'package:abely/core/widgets/dialogs/bottomsheet_widget.dart';
import 'package:abely/core/widgets/dialogs/doctorfilters_widget.dart';
import 'package:abely/core/widgets/inputs/searchbar_widget.dart';
import 'package:abely/core/widgets/lists/emptystate_widget.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/features/inner_features/configuracoes/notifications/notifications_view.dart';
import 'package:abely/features/inner_features/home/tabs/profissionais_controller.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Aba Profissionais da tela principal.
class ProfissionaisTab extends StatelessWidget {
  const ProfissionaisTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfissionaisController>();

    return Obx(
      () {
        if (controller.carregando.value) {
          return AbelyLoading.fullScreen();
        }

        return Column(
          children: [
            AbelyAppBar.withActions(
              title: 'Profissionais',
              showBackButton: false,
              actions: [_buildNotificationIcon()],
            ),

            AbelySpacer.medium(),
            
            // barra de busca com botão de filtros
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: AbelySearchBar(
                      hint: 'Buscar médicos',
                      onChanged: controller.atualizarBusca,
                      onSubmit: (_) => controller.navegarParaBuscaAvancada(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  AbelyIconButton.outlined(
                    icon: FluentIcons.options_24_regular,
                    onPressed: () => _abrirFiltros(context, controller),
                  ),
                ],
              ),
            ),

            AbelySpacer.medium(),

            // grid de médicos
            Expanded(
              child: controller.medicosExibidos.isEmpty
                  ? AbelyEmptyState(
                      icon: FluentIcons.doctor_24_regular,
                      message: 'Nenhum médico encontrado',
                      actionText: 'Limpar filtros',
                      onActionTap: controller.limparFiltros,
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(12),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: controller.medicosExibidos.length,
                      itemBuilder: (context, index) {
                        final medico = controller.medicosExibidos[index];
                        final isFavorito =
                            MockData.isMedicoFavorito(medico['id']);

                        return AbelyDoctorCard(
                          name: medico['nome'],
                          specialty: medico['especialidade'],
                          imageUrl: medico['imagemUrl'],
                          rating: medico['avaliacao'].toDouble(),
                          isFavorite: isFavorito,
                          onTap: () =>
                              controller.navegarParaPerfilMedico(medico['id']),
                          onFavoriteTap: () =>
                              controller.toggleFavorito(medico['id']),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  /// Abre bottom sheet de filtros avançados.
  void _abrirFiltros(BuildContext context, ProfissionaisController controller) {
    AbelyBottomSheet.multiPage(
      context: context,
      pages: [
        AbelyDoctorFilters.buildPage(context, controller),
      ],
    );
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
