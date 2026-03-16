import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/progress_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/widgets/rating_widget.dart';
import 'pages/selectdate_page.dart';
import 'pages/selecttime_page.dart';
import 'pages/confirm_page.dart';
import '../schedule/scheduleappointment_controller.dart';

/// Tela de agendamento de consulta com fluxo em 3 etapas.
class ScheduleAppointmentView extends StatelessWidget {
  const ScheduleAppointmentView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ScheduleAppointmentController());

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
                currentStep: controller.paginaAtual.value + 1,
                totalSteps: 3,
              ),
            ),
            Expanded(
              child: PageView(
                controller: controller.pageController,
                physics: NeverScrollableScrollPhysics(), // Navegação apenas por botões
                onPageChanged: (index) => controller.paginaAtual.value = index,
                children: [
                  SelectDatePage(),
                  SelectTimePage(),
                  ConfirmPage(),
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
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    medico['nome'],
                    style: Get.textTheme.titleMedium,
                  ),
                  SizedBox(height: 3),
                  Text(
                    medico['especialidade'],
                    style: Get.textTheme.bodyMedium?.copyWith(
                      color: Get.theme.colorScheme.secondary,
                    ),
                  ),
                  SizedBox(height: 6),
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
