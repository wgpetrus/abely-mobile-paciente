import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/dialogs/dialog_widget.dart';

/// Gerencia o cancelamento de agendamentos.
class CancelAppointmentController extends GetxController {
  final agendamento = Rxn<Map<String, dynamic>>();
  final medico = Rxn<Map<String, dynamic>>();
  final carregando = false.obs;

  @override
  void onInit() {
    super.onInit();
    final agendamentoId = Get.arguments as String?;
    
    if (agendamentoId != null) {
      agendamento.value = MockData.getAgendamentoById(agendamentoId);
      if (agendamento.value != null) {
        medico.value = MockData.getMedicoById(agendamento.value!['medicoId']);
      }
    }
  }

  /// Cancela o agendamento.
  Future<void> cancelarAgendamento(BuildContext context) async {
    carregando.value = true;
    
    // Simula cancelamento
    await Future.delayed(Duration(seconds: 1));
    
    carregando.value = false;

    if (context.mounted) {
      await AbelyDialog.show(
        context,
        AbelyDialog.success(
          message: 'Agendamento cancelado com sucesso!',
        ),
      );

      // Navega para Home (aba Agendamentos, tab Cancelados)
      Get.back(); // Fecha a tela de cancelamento
      Get.back(); // Volta para a tela anterior (detalhes ou lista)
    }
  }
}