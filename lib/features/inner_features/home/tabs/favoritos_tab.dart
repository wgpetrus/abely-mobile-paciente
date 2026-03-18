import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/cards/doctor_widget.dart';
import 'package:abely/core/widgets/lists/emptystate_widget.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/features/inner_features/configuracoes/notifications/notifications_view.dart';
import 'package:abely/features/inner_features/home/tabs/favoritos_controller.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Aba Favoritos da tela principal.
class FavoritosTab extends StatelessWidget {
  const FavoritosTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FavoritosController>();

    return Obx(
      () {
        if (controller.carregando.value) {
          return AbelyLoading.fullScreen();
        }

        if (controller.medicosFavoritos.isEmpty) {
          return Column(
            children: [
              AbelyAppBar.withActions(
                title: 'Favoritos',
                showBackButton: false,
                actions: [_buildNotificationIcon()],
              ),
              Expanded(
                child: AbelyEmptyState(
                  icon: FluentIcons.heart_24_regular,
                  message: 'Nenhum favorito ainda',
                  actionText: 'Explorar médicos',
                  onActionTap: controller.navegarParaProfissionais,
                ),
              ),
            ],
          );
        }

        return Column(
          children: [
            AbelyAppBar.withActions(
              title: 'Favoritos',
              showBackButton: false,
              actions: [_buildNotificationIcon()],
            ),

            AbelySpacer.medium(),

            // grid de médicos favoritos
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemCount: controller.medicosFavoritos.length,
                itemBuilder: (context, index) {
                  final medico = controller.medicosFavoritos[index];

                  return AbelyDoctorCard(
                    name: medico['nome'],
                    specialty: medico['especialidade'],
                    imageUrl: medico['imagemUrl'],
                    rating: medico['avaliacao'].toDouble(),
                    isFavorite: true,
                    onTap: () =>
                        controller.navegarParaPerfilMedico(medico['id']),
                    onFavoriteTap: () =>
                        controller.removerFavorito(medico['id']),
                  );
                },
              ),
            ),
          ],
        );
      },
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
