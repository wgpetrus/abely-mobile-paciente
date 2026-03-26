import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da tela de pagamento.
class PagamentoController extends GetxController {
  // Estado
  final formaPagamentoSelecionada = Rx<String?>(null);
  final carregando = false.obs;
  final salvarCartao = false.obs;
  
  // Dados do agendamento
  final agendamento = Rx<Map<String, dynamic>?>(null);
  
  // Controllers de campos
  final numeroCartaoController = TextEditingController();
  final nomeCartaoController = TextEditingController();
  final validadeController = TextEditingController();
  final cvvController = TextEditingController();
  final pixCodigoController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    carregarDadosAgendamento();
  }

  @override
  void onClose() {
    numeroCartaoController.dispose();
    nomeCartaoController.dispose();
    validadeController.dispose();
    cvvController.dispose();
    pixCodigoController.dispose();
    super.onClose();
  }

  /// Simula carregamento dos dados do agendamento
  Future<void> carregarDadosAgendamento() async {
    carregando.value = true;
    
    // Simular carregamento
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Dados mockados serão passados via construtor da view
    
    carregando.value = false;
  }

  /// Define os dados do agendamento recebidos da tela anterior
  void definirAgendamento(Map<String, dynamic> dados) {
    agendamento.value = dados;
  }

  /// Valida campos e simula processamento de pagamento
  Future<bool> confirmarPagamento() async {
    // Validar se método de pagamento foi selecionado
    if (formaPagamentoSelecionada.value == null) {
      return false;
    }

    // Validar campos específicos por método
    if (formaPagamentoSelecionada.value == 'Cartão de crédito' ||
        formaPagamentoSelecionada.value == 'Cartão de débito') {
      if (numeroCartaoController.text.isEmpty ||
          nomeCartaoController.text.isEmpty ||
          validadeController.text.isEmpty ||
          cvvController.text.isEmpty) {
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
