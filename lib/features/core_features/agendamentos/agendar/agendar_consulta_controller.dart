import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o fluxo de agendamento e reagendamento de consultas.
class AgendarConsultaController extends GetxController {
  final medico_id = ''.obs;
  final agendamento_id = ''.obs;
  final data_selecionada = Rxn<DateTime>();
  final horario_selecionado = ''.obs;
  final carregando = false.obs;
  final horarios_disponiveis = <String>[].obs;

  final medico = Rxn<Map<String, dynamic>>();
  final agendamento_atual = Rxn<Map<String, dynamic>>();

  // Controle do PageView
  late PageController page_controller;
  final pagina_atual = 0.obs;

  @override
  void onInit() {
    super.onInit();
    page_controller = PageController();
    final args = Get.arguments;
    
    if (args != null) {
      // aceita tanto String (medico_id direto) quanto Map
      if (args is String) {
        // recebeu apenas medico_id como String
        medico_id.value = args;
      } else if (args is Map<String, dynamic>) {
        // recebeu Map com medico_id e/ou agendamento_id
        medico_id.value = args['medico_id'] ?? '';
        agendamento_id.value = args['agendamento_id'] ?? '';
      }

      if (medico_id.value.isNotEmpty) {
        medico.value = MockData.getMedicoById(medico_id.value);
      }

      if (agendamento_id.value.isNotEmpty) {
        agendamento_atual.value = MockData.getAgendamentoById(agendamento_id.value);
        if (agendamento_atual.value != null && medico.value == null) {
          medico.value = MockData.getMedicoById(agendamento_atual.value!['medico_id']);
        }
      }
    }
  }

  /// Seleciona uma data e carrega horários disponíveis.
  Future<void> selecionar_data(DateTime data) async {
    data_selecionada.value = data;
    horario_selecionado.value = '';
    await carregar_horarios_disponiveis();
  }

  /// Carrega horários disponíveis para a data selecionada.
  Future<void> carregar_horarios_disponiveis() async {
    if (data_selecionada.value == null) return;

    carregando.value = true;
    await Future.delayed(Duration(milliseconds: 500));

    horarios_disponiveis.value =
        MockData.getHorariosDisponiveisPorData(data_selecionada.value!);

    carregando.value = false;
  }

  /// Seleciona um horário.
  void selecionar_horario(String horario) {
    horario_selecionado.value = horario;
  }

  /// Verifica se pode confirmar o agendamento.
  bool get pode_confirmar =>
      data_selecionada.value != null && horario_selecionado.value.isNotEmpty;

  /// Confirma o agendamento.
  Future<void> confirmar_agendamento() async {
    if (!pode_confirmar) return;

    carregando.value = true;
    await Future.delayed(Duration(seconds: 1));
    carregando.value = false;
  }

  /// Confirma o reagendamento.
  Future<void> confirmar_reagendamento() async {
    if (!pode_confirmar) return;

    carregando.value = true;
    await Future.delayed(Duration(seconds: 1));
    carregando.value = false;
  }

  /// Navega para a próxima página.
  void proxima_pagina() {
    if (pagina_atual.value < 2) {
      pagina_atual.value++;
      page_controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Navega para a página anterior.
  void pagina_anterior() {
    if (pagina_atual.value > 0) {
      pagina_atual.value--;
      page_controller.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void onClose() {
    page_controller.dispose();
    super.onClose();
  }
}
