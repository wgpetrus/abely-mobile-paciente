import 'package:abely/core/widgets/cards/doctor_widget.dart';
import 'package:abely/core/widgets/lists/emptystate_widget.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/features/inner_features/home/tabs/favoritos_controller.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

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
          return AbelyEmptyState(
            icon: FontAwesomeIcons.heart,
            message: 'Nenhum favorito ainda',
            actionText: 'Explorar médicos',
            onActionTap: controller.navegarParaProfissionais,
          );
        }

        return Column(
          children: [
            AbelyAppBar.simple(
              title: 'Favoritos',
              showBackButton: false,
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
}
