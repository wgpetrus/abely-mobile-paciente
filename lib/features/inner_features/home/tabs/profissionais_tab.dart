import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/cards/doctor_widget.dart';
import 'package:abely/core/widgets/inputs/searchbar_widget.dart';
import 'package:abely/core/widgets/lists/emptystate_widget.dart';
import 'package:abely/core/widgets/navigation/chip_widget.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/features/inner_features/home/tabs/profissionais_controller.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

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
            AbelyAppBar.simple(
              title: 'Profissionais',
              showBackButton: false,
            ),

            AbelySpacer.medium(),
            
            // barra de busca
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: AbelySearchBar(
                hint: 'Buscar médicos',
                onChanged: controller.atualizarBusca,
                onSubmit: (_) => controller.navegarParaBuscaAvancada(),
              ),
            ),

            AbelySpacer.medium(),

            // filtros de especialidade
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: controller.filtrosDisponiveis.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filtro = controller.filtrosDisponiveis[index];
                  final selecionado =
                      controller.filtroSelecionado.value == filtro;

                  return AbelyChip(
                    label: filtro,
                    isSelected: selecionado,
                    onTap: () => controller.aplicarFiltro(filtro),
                  );
                },
              ),
            ),

            AbelySpacer.medium(),

            // grid de médicos
            Expanded(
              child: controller.medicosExibidos.isEmpty
                  ? AbelyEmptyState(
                      icon: FontAwesomeIcons.userDoctor,
                      message: 'Nenhum médico encontrado',
                      actionText: 'Limpar filtros',
                      onActionTap: () {
                        controller.aplicarFiltro('Todos');
                        controller.atualizarBusca('');
                      },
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
}
