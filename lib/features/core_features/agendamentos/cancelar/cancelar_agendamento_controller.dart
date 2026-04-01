import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/dialogs/dialog_widget.dart';

/// Gerencia o cancelamento de agendamentos.
class CancelarAgendamentoController extends GetxController {
  final agendamento = Rxn<Map<String, dynamic>>();
  final medico = Rxn<Map<String, dynamic>>();
  final carregando = false.obs;

  @override
  void onInit() {
    super.onInit();
    final agendamento_id = Get.arguments as String?;
    
    if (agendamento_id != null) {
      agendamento.value = MockData.getAgendamentoById(agendamento_id);
      if (agendamento.value != null) {
        medico.value = MockData.getMedicoById(agendamento.value!['medico_id']);
      }
    }
  }

  /// Cancela o agendamento.
  Future<void> cancelar_agendamento(BuildContext context) async {
    carregando.value = true;
    
    // Simula cancelamento
    await Future.delayed(Duration(seconds: 1));
    
    // TODO: Implementar reembolso automático ao cancelar consulta paga
    // Quando: Antes de integrar com gateway de pagamento real
    // O que fazer:
    // 1. Verificar se agendamento tem pagamento associado (buscar por agendamento_id em MockData.pagamentos)
    // 2. Se tiver pagamento com status 'pago', iniciar processo de reembolso automaticamente
    // 3. Atualizar status do pagamento para 'reembolso_em_andamento'
    // 4. Registrar data de solicitação de reembolso
    // 5. Atualizar mensagem de sucesso para incluir informação sobre reembolso:
    //    "Agendamento cancelado com sucesso! O reembolso será processado em até 5 dias úteis."
    // Motivo: Pagamento é feito no momento do agendamento, então cancelamento deve gerar reembolso automático
    // Referência: Estratégia 1 de UX para reembolso (discussão com usuário)
    
    carregando.value = false;

    if (context.mounted) {
      await AbelyDialog.show(
        context,
        AbelyDialog.success(
          message: 'Agendamento cancelado com sucesso!\n\nO reembolso será processado automaticamente em até 5 dias úteis.',
        ),
      );

      // Navega para Home (aba Agendamentos, tab Cancelados)
      Get.back(); // Fecha a tela de cancelamento
      Get.back(); // Volta para a tela anterior (detalhes ou lista)
    }
  }
}