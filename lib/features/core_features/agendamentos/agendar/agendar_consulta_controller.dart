import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o fluxo de agendamento e reagendamento de consultas.
class AgendarConsultaController extends GetxController {
  final medico_id = ''.obs;
  final agendamento_id = ''.obs;
  final data_selecionada = Rxn<DateTime>();
  final horario_selecionado = ''.obs;
  final is_loading = false.obs;
  final horarios_disponiveis = <String>[].obs;

  final medico = Rxn<Map<String, dynamic>>();
  final agendamento_atual = Rxn<Map<String, dynamic>>();

  late PageController page_controller;
  final pagina_atual = 0.obs;

  @override
  void onInit() {
    super.onInit();
    page_controller = PageController();
    final args = Get.arguments;
    
    if (args != null) {
      if (args is String) {
        medico_id.value = args;
      } else if (args is Map<String, dynamic>) {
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
  Future<void> selecionarData(DateTime data) async {
    data_selecionada.value = data;
    horario_selecionado.value = '';
    await carregarHorariosDisponiveis();
  }

  /// Carrega horários disponíveis para a data selecionada.
  Future<void> carregarHorariosDisponiveis() async {
    if (data_selecionada.value == null) return;

    is_loading.value = true;
    await Future.delayed(Duration(milliseconds: 500));

    horarios_disponiveis.value =
        MockData.getHorariosDisponiveisPorData(data_selecionada.value!);

    is_loading.value = false;
  }

  /// Seleciona um horário.
  void selecionarHorario(String horario) {
    horario_selecionado.value = horario;
  }

  /// Verifica se pode confirmar o agendamento.
  bool get podeConfirmar =>
      data_selecionada.value != null && horario_selecionado.value.isNotEmpty;

  /// Confirma o agendamento.
  Future<void> confirmarAgendamento() async {
    if (!podeConfirmar) return;

    is_loading.value = true;
    await Future.delayed(Duration(seconds: 1));
    is_loading.value = false;
  }

  /// Confirma o reagendamento.
  Future<void> confirmarReagendamento() async {
    if (!podeConfirmar) return;

    is_loading.value = true;
    await Future.delayed(Duration(seconds: 1));
    is_loading.value = false;
  }

  /// Navega para a próxima página.
  void proximaPagina() {
    if (pagina_atual.value < 2) {
      pagina_atual.value++;
      page_controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Navega para a página anterior.
  void paginaAnterior() {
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
