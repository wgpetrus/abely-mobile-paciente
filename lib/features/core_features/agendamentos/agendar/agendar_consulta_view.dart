import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/progress_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/widgets/rating_widget.dart';
import 'pages/selecionardata_page.dart';
import 'pages/selecionarhora_page.dart';
import 'pages/confirmar_page.dart';
import 'agendar_consulta_controller.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Tela de agendamento de consulta com fluxo em 3 etapas.
class AgendarConsultaView extends StatelessWidget {
  const AgendarConsultaView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AgendarConsultaController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Agendar Consulta',
        showBackButton: true,
      ),
      body: Obx(() {
        if (controller.medico.value == null) {
          return Center(
            child: AbelyLoading.inline(),
          );
        }

        return Column(
          children: [
            _buildDoctorCard(controller.medico.value!),
            // Indicador de progresso
            Padding(
              padding: EdgeInsets.all(12),
              child: AbelyProgressIndicator(
                currentStep: controller.pagina_atual.value + 1,
                totalSteps: 3,
              ),
            ),
            Expanded(
              child: PageView(
                controller: controller.page_controller,
                physics: NeverScrollableScrollPhysics(), // Navegação apenas por botões
                onPageChanged: (index) => controller.pagina_atual.value = index,
                children: [
                  SelecionarDataPage(),
                  SelecionarHoraPage(),
                  ConfirmarPage(),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildDoctorCard(Map<String, dynamic> medico) {
    return Container(
      padding: EdgeInsets.all(12),
      child: AbelyCard(
        hasShadow: true,
        child: Row(
          children: [
            AbelyAvatar.large(
              imageUrl: medico['imagemUrl'],
              name: medico['nome'],
            ),
            AbelySpacer.horizontalMedium(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    medico['nome'],
                    style: Get.textTheme.titleMedium,
                  ),
                  AbelySpacer.small(),
                  Text(
                    medico['especialidade'],
                    style: Get.textTheme.bodyMedium?.copyWith(
                      color: Get.theme.colorScheme.secondary,
                    ),
                  ),
                  AbelySpacer.small(),
                  AbelyRating(
                    rating: medico['avaliacao'].toDouble(),
                    showNumber: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
