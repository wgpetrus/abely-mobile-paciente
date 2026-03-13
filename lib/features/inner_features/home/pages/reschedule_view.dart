import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/progress_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'scheduleappointment_controller.dart';
import 'reschedule/reschedule_selectdate_page.dart';
import 'reschedule/reschedule_selecttime_page.dart';
import 'reschedule/reschedule_confirm_page.dart';

/// Tela de reagendamento de consulta com fluxo em 3 etapas.
class RescheduleView extends StatelessWidget {
  const RescheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ScheduleAppointmentController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Reagendar Consulta',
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
                physics: NeverScrollableScrollPhysics(),
                onPageChanged: (index) => controller.paginaAtual.value = index,
                children: [
                  RescheduleSelectDatePage(),
                  RescheduleSelectTimePage(),
                  RescheduleConfirmPage(),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
