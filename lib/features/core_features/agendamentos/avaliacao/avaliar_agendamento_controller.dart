import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o estado e fluxo da tela de avaliação de consulta
class AvaliarAgendamentoController extends GetxController {
  final agendamento_id = ''.obs;
  final avaliacao_geral = 0.obs;
  final comentario_controller = TextEditingController();
  final pontualidade = 0.obs;
  final atencao = 0.obs;
  final ambiente = 0.obs;
  final recomendaria = false.obs;
  final is_loading = false.obs;
  final comentario_length = 0.obs;

  Map<String, dynamic>? _agendamento;
  Map<String, dynamic>? _medico;

  Map<String, dynamic>? get agendamento => _agendamento;
  Map<String, dynamic>? get medico => _medico;

  @override
  void onInit() {
    super.onInit();
    comentario_controller.addListener(_atualizarContador);
  }

  void _atualizarContador() {
    comentario_length.value = comentario_controller.text.length;
  }

  /// Carrega os dados da consulta do MockData
  Future<void> carregarDadosConsulta(String id) async {
    is_loading.value = true;
    agendamento_id.value = id;

    await Future.delayed(const Duration(milliseconds: 500));

    _agendamento = MockData.getAgendamentoById(id);
    
    if (_agendamento != null) {
      final medico_id = _agendamento!['medico_id'] as String;
      _medico = MockData.getMedicoById(medico_id);
    }

    is_loading.value = false;
  }

  /// Valida se a avaliação geral foi preenchida
  bool validarAvaliacao() {
    return avaliacao_geral.value > 0;
  }

  /// Simula o envio da avaliação
  Future<bool> enviarAvaliacao() async {
    if (!validarAvaliacao()) {
      return false;
    }

    is_loading.value = true;

    await Future.delayed(const Duration(seconds: 1));

    is_loading.value = false;

    return true;
  }

  /// Callback para pular a avaliação
  void pular() {
    // view navega de volta
  }

  @override
  void onClose() {
    comentario_controller.dispose();
    super.onClose();
  }
}
