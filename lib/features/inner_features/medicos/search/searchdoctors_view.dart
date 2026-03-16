import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/inputs/searchbar_widget.dart';
import 'package:abely/core/widgets/cards/doctor_widget.dart';
import 'package:abely/core/widgets/lists/emptystate_widget.dart';
import 'package:abely/core/widgets/buttons/iconbutton_widget.dart';
import 'package:abely/core/widgets/dialogs/bottomsheet_widget.dart';
import 'package:abely/core/widgets/dialogs/doctorfilters_widget.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/inner_features/medicos/search/searchdoctors_controller.dart';
import 'package:abely/features/inner_features/medicos/profile/doctorprofile_view.dart';

/// Tela de busca de médicos com filtro em tempo real.
class SearchDoctorsView extends StatelessWidget {
  const SearchDoctorsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SearchDoctorsController());

    return Scaffold(
      backgroundColor: Get.theme.colorScheme.surface,
      appBar: AbelyAppBar.simple(
        title: 'Buscar Médicos',
        showBackButton: true,
      ),
      body: Column(
        children: [
          // Barra de busca com botão de filtros
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: AbelySearchBar(
                    hint: 'Buscar por nome ou especialidade',
                    controller: controller.buscaController,
                    onChanged: controller.buscarMedicos,
                  ),
                ),
                const SizedBox(width: 6),
                AbelyIconButton.outlined(
                  icon: FontAwesomeIcons.sliders,
                  onPressed: () => _abrirFiltros(context),
                ),
              ],
            ),
          ),

          // Resultados da busca
          Expanded(
            child: Obx(() {
              if (controller.carregando.value) {
                return AbelyLoading.fullScreen();
              }

              if (controller.buscando.value) {
                return AbelyLoading.inline();
              }

              if (controller.medicosExibidos.isEmpty) {
                return AbelyEmptyState(
                  icon: FontAwesomeIcons.userDoctor,
                  message: 'Nenhum médico encontrado',
                );
              }

              return GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemCount: controller.medicosExibidos.length,
                itemBuilder: (context, index) {
                  final medico = controller.medicosExibidos[index];
                  final isFavorito = MockData.isMedicoFavorito(medico['id']);

                  return AbelyDoctorCard(
                    name: medico['nome'],
                    specialty: medico['especialidade'],
                    imageUrl: medico['imagemUrl'],
                    rating: medico['avaliacao'].toDouble(),
                    isFavorite: isFavorito,
                    onTap: () => Get.to(
                      () => const DoctorProfileView(),
                      arguments: {'medicoId': medico['id']},
                    ),
                    onFavoriteTap: () {
                      MockData.toggleFavorito(medico['id']);
                      controller.medicosExibidos.refresh();
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  /// Abre o bottom sheet de filtros usando Wolt Modal Sheet.
  void _abrirFiltros(BuildContext context) {
    final controller = Get.find<SearchDoctorsController>();
    
    AbelyBottomSheet.multiPage(
      context: context,
      pages: [AbelyDoctorFilters.buildPage(context, controller)],
      isDismissible: true,
    );
  }
}
