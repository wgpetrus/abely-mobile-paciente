import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/cards/bannercarousel_widget.dart';
import 'package:abely/core/widgets/cards/doctor_widget.dart';
import 'package:abely/core/widgets/cards/nextappointment_widget.dart';
import 'package:abely/core/widgets/cards/shortcut_widget.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/features/inner_features/configuracoes/notifications/notifications_view.dart';
import 'package:abely/features/inner_features/home/tabs/inicio_controller.dart';
import 'package:abely/core/helpers/appwrite_client.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'package:abely/design_system_test_view.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';

/// Aba Início da tela principal.
class InicioTab extends StatelessWidget {
  const InicioTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<InicioController>();

    return Obx(
      () {
        if (controller.carregando.value) {
          return AbelyLoading.fullScreen();
        }

        return Column(
          children: [
            AbelyAppBar.withActions(
              title: 'Início',
              showBackButton: false,
              leading: _buildDesignSystemButton(),
              actions: [_buildNotificationIcon()],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AbelySpacer.medium(),
                    
                    _buildAppwriteTestButton(),
                    
                    AbelySpacer.medium(),
                    
              if (controller.proximoAgendamento.value != null &&
                  controller.medicoProximoAgendamento.value != null)
                _buildProximoAgendamento(),

              if (controller.proximoAgendamento.value != null)
                AbelySpacer.large(),

              _buildAtalhos(),

              AbelySpacer.large(),

              if (controller.banners.isNotEmpty) _buildBanners(),

              if (controller.banners.isNotEmpty) AbelySpacer.large(),

                    _buildMedicosRecomendados(),

                    AbelySpacer.large(),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  /// Botão de teste do Appwrite
  Widget _buildAppwriteTestButton() {
    return Center(
      child: ElevatedButton(
        onPressed: () async {
          try {
            await client.ping();
            AbelySnackbar.success('Ping enviado com sucesso!');
          } catch (e) {
            AbelySnackbar.error('Erro ao enviar ping: $e');
          }
        },
        child: const Text('Send a ping'),
      ),
    );
  }

  Widget _buildProximoAgendamento() {
    final controller = Get.find<InicioController>();
    final agendamento = controller.proximoAgendamento.value!;
    final medico = controller.medicoProximoAgendamento.value!;

    return AbelyNextAppointmentCard(
      doctorName: medico['nome'],
      doctorSpecialty: medico['especialidade'],
      doctorImageUrl: medico['imagemUrl'],
      date: agendamento['data'],
      time: agendamento['horario'],
      onTap: controller.navegarParaDetalhesAgendamento,
    );
  }

  Widget _buildAtalhos() {
    final controller = Get.find<InicioController>();
    return Row(
      children: [
        Expanded(
          child: AbelyShortcutCard(
            icon: FluentIcons.calendar_24_regular,
            label: 'Agendar Consulta',
            onTap: controller.navegarParaAgendarConsulta,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: AbelyShortcutCard(
            icon: FluentIcons.history_24_regular,
            label: 'Ver Histórico',
            onTap: controller.navegarParaHistorico,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: AbelyShortcutCard(
            icon: FluentIcons.vehicle_truck_24_regular,
            label: 'Emergência',
            onTap: controller.navegarParaEmergencia,
          ),
        ),
      ],
    );
  }

  Widget _buildBanners() {
    final controller = Get.find<InicioController>();
    return AbelyBannerCarousel(
      banners: controller.banners,
      height: 200,
      onBannerTap: (banner) {
        // navegação para link do banner se existir
      },
    );
  }

  Widget _buildMedicosRecomendados() {
    final controller = Get.find<InicioController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(
          text: 'Médicos Recomendados',
        ),
        AbelySpacer.medium(),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemCount: controller.medicosRecomendados.length,
          itemBuilder: (context, index) {
            final medico = controller.medicosRecomendados[index];
            final isFavorito = MockData.isMedicoFavorito(medico['id']);

            return AbelyDoctorCard(
              name: medico['nome'],
              specialty: medico['especialidade'],
              imageUrl: medico['imagemUrl'],
              rating: medico['avaliacao'].toDouble(),
              isFavorite: isFavorito,
              onTap: () => controller.navegarParaPerfilMedico(medico['id']),
              onFavoriteTap: () => controller.toggleFavorito(medico['id']),
            );
          },
        ),
      ],
    );
  }

  /// Botão para acessar tela de teste do Design System.
  Widget _buildDesignSystemButton() {
    return IconButton(
      icon: const Icon(FluentIcons.wrench_24_regular),
      color: Get.theme.colorScheme.onPrimary,
      onPressed: () => Get.to(() => const DesignSystemTestView()),
      tooltip: 'Design System',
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
