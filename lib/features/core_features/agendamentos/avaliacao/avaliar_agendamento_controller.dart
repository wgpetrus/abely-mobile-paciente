import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o estado e fluxo da tela de avaliação de consulta
class AvaliarAgendamentoController extends GetxController {
  final appointment_id = ''.obs;
  final avaliacao_geral = 0.obs;
  final comentario_controller = TextEditingController();
  final pontualidade = 0.obs;
  final atencao = 0.obs;
  final ambiente = 0.obs;
  final recomendaria = false.obs;
  final carregando = false.obs;
  final comentario_length = 0.obs;

  Map<String, dynamic>? _agendamento;
  Map<String, dynamic>? _medico;

  Map<String, dynamic>? get agendamento => _agendamento;
  Map<String, dynamic>? get medico => _medico;

  @override
  void onInit() {
    super.onInit();
    comentario_controller.addListener(_atualizar_contador);
  }

  void _atualizar_contador() {
    comentario_length.value = comentario_controller.text.length;
  }

  /// Carrega os dados da consulta do MockData
  Future<void> carregar_dados_consulta(String id) async {
    carregando.value = true;
    appointment_id.value = id;

    await Future.delayed(const Duration(milliseconds: 500));

    _agendamento = MockData.getAgendamentoById(id);
    
    if (_agendamento != null) {
      final medico_id = _agendamento!['medico_id'] as String;
      _medico = MockData.getMedicoById(medico_id);
    }

    carregando.value = false;
  }

  /// Valida se a avaliação geral foi preenchida
  bool validar_avaliacao() {
    return avaliacao_geral.value > 0;
  }

  /// Simula o envio da avaliação
  Future<bool> enviar_avaliacao() async {
    if (!validar_avaliacao()) {
      return false;
    }

    carregando.value = true;

    await Future.delayed(const Duration(seconds: 1));

    carregando.value = false;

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
