import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o estado e fluxo da tela de avaliação de consulta
class AvaliarAgendamentoController extends GetxController {
  final appointmentId = ''.obs;
  final avaliacaoGeral = 0.obs;
  final comentarioController = TextEditingController();
  final pontualidade = 0.obs;
  final atencao = 0.obs;
  final ambiente = 0.obs;
  final recomendaria = false.obs;
  final carregando = false.obs;
  final comentarioLength = 0.obs;

  Map<String, dynamic>? _agendamento;
  Map<String, dynamic>? _medico;

  Map<String, dynamic>? get agendamento => _agendamento;
  Map<String, dynamic>? get medico => _medico;

  @override
  void onInit() {
    super.onInit();
    comentarioController.addListener(_atualizarContador);
  }

  void _atualizarContador() {
    comentarioLength.value = comentarioController.text.length;
  }

  /// Carrega os dados da consulta do MockData
  Future<void> carregarDadosConsulta(String id) async {
    carregando.value = true;
    appointmentId.value = id;

    await Future.delayed(const Duration(milliseconds: 500));

    _agendamento = MockData.getAgendamentoById(id);
    
    if (_agendamento != null) {
      final medicoId = _agendamento!['medicoId'] as String;
      _medico = MockData.getMedicoById(medicoId);
    }

    carregando.value = false;
  }

  /// Valida se a avaliação geral foi preenchida
  bool validarAvaliacao() {
    return avaliacaoGeral.value > 0;
  }

  /// Simula o envio da avaliação
  Future<bool> enviarAvaliacao() async {
    if (!validarAvaliacao()) {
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
    comentarioController.dispose();
    super.onClose();
  }
}
