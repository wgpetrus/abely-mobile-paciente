import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da tela de pagamento.
class PagamentoController extends GetxController {
  final formapagamento_selecionada = Rx<String?>(null);
  final is_loading = false.obs;
  final salvar_cartao = false.obs;
  final agendamento = Rx<Map<String, dynamic>?>(null);
  final numerocartao_controller = TextEditingController();
  final nomecartao_controller = TextEditingController();
  final validade_controller = TextEditingController();
  final cvv_controller = TextEditingController();
  final pixcodigo_controller = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    carregarDadosAgendamento();
  }

  @override
  void onClose() {
    numerocartao_controller.dispose();
    nomecartao_controller.dispose();
    validade_controller.dispose();
    cvv_controller.dispose();
    pixcodigo_controller.dispose();
    super.onClose();
  }

  /// Simula carregamento dos dados do agendamento
  Future<void> carregarDadosAgendamento() async {
    is_loading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));
    
    is_loading.value = false;
  }

  /// Define os dados do agendamento recebidos da tela anterior
  void definirAgendamento(Map<String, dynamic> dados) {
    agendamento.value = dados;
  }

  /// Valida campos e simula processamento de pagamento
  Future<bool> confirmarPagamento() async {
    if (formapagamento_selecionada.value == null) {
      return false;
    }
    if (formapagamento_selecionada.value == 'Cartão de crédito' ||
        formapagamento_selecionada.value == 'Cartão de débito') {
      if (numerocartao_controller.text.isEmpty ||
          nomecartao_controller.text.isEmpty ||
          validade_controller.text.isEmpty ||
          cvv_controller.text.isEmpty) {
        return false;
      }
    }
    is_loading.value = true;
    await Future.delayed(const Duration(seconds: 2));
    is_loading.value = false;

    return true;
  }

  /// Callback para cancelar pagamento
  void cancelar() {
    // View irá navegar de volta
  }
}
