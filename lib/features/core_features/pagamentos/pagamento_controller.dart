import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da tela de pagamento.
class PagamentoController extends GetxController {
  // Estado
  final forma_pagamento_selecionada = Rx<String?>(null);
  final carregando = false.obs;
  final salvar_cartao = false.obs;
  
  // Dados do agendamento
  final agendamento = Rx<Map<String, dynamic>?>(null);
  
  // Controllers de campos
  final numero_cartao_controller = TextEditingController();
  final nome_cartao_controller = TextEditingController();
  final validade_controller = TextEditingController();
  final cvv_controller = TextEditingController();
  final pix_codigo_controller = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    carregar_dados_agendamento();
  }

  @override
  void onClose() {
    numero_cartao_controller.dispose();
    nome_cartao_controller.dispose();
    validade_controller.dispose();
    cvv_controller.dispose();
    pix_codigo_controller.dispose();
    super.onClose();
  }

  /// Simula carregamento dos dados do agendamento
  Future<void> carregar_dados_agendamento() async {
    carregando.value = true;
    
    // Simular carregamento
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Dados mockados serão passados via construtor da view
    
    carregando.value = false;
  }

  /// Define os dados do agendamento recebidos da tela anterior
  void definir_agendamento(Map<String, dynamic> dados) {
    agendamento.value = dados;
  }

  /// Valida campos e simula processamento de pagamento
  Future<bool> confirmar_pagamento() async {
    // Validar se método de pagamento foi selecionado
    if (forma_pagamento_selecionada.value == null) {
      return false;
    }

    // Validar campos específicos por método
    if (forma_pagamento_selecionada.value == 'Cartão de crédito' ||
        forma_pagamento_selecionada.value == 'Cartão de débito') {
      if (numero_cartao_controller.text.isEmpty ||
          nome_cartao_controller.text.isEmpty ||
          validade_controller.text.isEmpty ||
          cvv_controller.text.isEmpty) {
        return false;
      }
    }

    // Simular processamento
    carregando.value = true;
    await Future.delayed(const Duration(seconds: 2));
    carregando.value = false;

    return true;
  }

  /// Callback para cancelar pagamento
  void cancelar() {
    // View irá navegar de volta
  }
}
