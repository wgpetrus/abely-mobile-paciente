import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/inputs/searchbar_widget.dart';
import 'package:abely/core/widgets/cards/doctor_widget.dart';
import 'package:abely/core/widgets/lists/emptystate_widget.dart';
import 'package:abely/core/widgets/buttons/iconbutton_widget.dart';
import 'package:abely/core/widgets/dialogs/bottomsheet_widget.dart';
import 'package:abely/core/widgets/dialogs/doctorfilters_widget.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/medicos/busca/buscar_medicos_controller.dart';
import 'package:abely/features/core_features/medicos/perfil/perfil_medico_view.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Tela de busca de médicos com filtro em tempo real.
class BuscarMedicosView extends StatelessWidget {
  const BuscarMedicosView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BuscarMedicosController());

    return Scaffold(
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
                  child: AbelySearchField(
                    hint: 'Buscar por nome ou especialidade',
                    controller: controller.busca_controller,
                    onChanged: controller.buscar_medicos,
                  ),
                ),
                AbelySpacer.horizontalSmall(),
                AbelyIconButton(
                  icon: FluentIcons.options_24_regular,
                  onPressed: () => _abrir_filtros(context),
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

              if (controller.esta_buscando.value) {
                return AbelyLoading.inline();
              }

              if (controller.medicos_exibidos.isEmpty) {
                return AbelyEmptyState(
                  icon: FluentIcons.doctor_24_regular,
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
                itemCount: controller.medicos_exibidos.length,
                itemBuilder: (context, index) {
                  final medico = controller.medicos_exibidos[index];
                  final is_favorito = MockData.is_medico_favorito(medico['id']);

                  return AbelyDoctorCard(
                    name: medico['nome'],
                    specialty: medico['especialidade'],
                    imageUrl: medico['imagemUrl'],
                    rating: medico['avaliacao'].toDouble(),
                    isFavorite: is_favorito,
                    onTap: () => Get.to(
                      () => const PerfilMedicoView(),
                      arguments: {'medico_id': medico['id']},
                    ),
                    onFavoriteTap: () {
                      MockData.toggle_favorito(medico['id']);
                      controller.medicos_exibidos.refresh();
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
  void _abrir_filtros(BuildContext context) {
    final controller = Get.find<BuscarMedicosController>();
    
    AbelyBottomSheet.multiPage(
      context: context,
      pages: [AbelyDoctorFilters.buildPage(context, controller)],
      isDismissible: true,
    );
  }
}
