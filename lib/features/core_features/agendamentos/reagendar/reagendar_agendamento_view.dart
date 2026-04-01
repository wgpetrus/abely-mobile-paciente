import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/progress_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import '../agendar/agendar_consulta_controller.dart';
import 'pages/selecionardata_page.dart';
import 'pages/selecionarhora_page.dart';
import 'pages/confirmar_page.dart';

/// Tela de reagendamento de consulta com fluxo em 3 etapas.
class ReagendarAgendamentoView extends StatelessWidget {
  const ReagendarAgendamentoView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AgendarConsultaController());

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
                currentStep: controller.pagina_atual.value + 1,
                totalSteps: 3,
              ),
            ),
            Expanded(
              child: PageView(
                controller: controller.page_controller,
                physics: NeverScrollableScrollPhysics(),
                onPageChanged: (index) => controller.pagina_atual.value = index,
                children: [
                  ReagendarSelecionarDataPage(),
                  ReagendarSelecionarHoraPage(),
                  ReagendarConfirmarPage(),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
