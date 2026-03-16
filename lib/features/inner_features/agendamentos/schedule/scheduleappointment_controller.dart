import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o fluxo de agendamento e reagendamento de consultas.
class ScheduleAppointmentController extends GetxController {
  final medicoId = ''.obs;
  final agendamentoId = ''.obs;
  final dataSelecionada = Rxn<DateTime>();
  final horarioSelecionado = ''.obs;
  final carregando = false.obs;
  final horariosDisponiveis = <String>[].obs;

  final medico = Rxn<Map<String, dynamic>>();
  final agendamentoAtual = Rxn<Map<String, dynamic>>();

  // Controle do PageView
  late PageController pageController;
  final paginaAtual = 0.obs;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
    final args = Get.arguments;
    
    if (args != null) {
      // aceita tanto String (medicoId direto) quanto Map
      if (args is String) {
        // recebeu apenas medicoId como String
        medicoId.value = args;
      } else if (args is Map<String, dynamic>) {
        // recebeu Map com medicoId e/ou agendamentoId
        medicoId.value = args['medicoId'] ?? '';
        agendamentoId.value = args['agendamentoId'] ?? '';
      }

      if (medicoId.value.isNotEmpty) {
        medico.value = MockData.getMedicoById(medicoId.value);
      }

      if (agendamentoId.value.isNotEmpty) {
        agendamentoAtual.value = MockData.getAgendamentoById(agendamentoId.value);
        if (agendamentoAtual.value != null && medico.value == null) {
          medico.value = MockData.getMedicoById(agendamentoAtual.value!['medicoId']);
        }
      }
    }
  }

  /// Seleciona uma data e carrega horários disponíveis.
  Future<void> selecionarData(DateTime data) async {
    dataSelecionada.value = data;
    horarioSelecionado.value = '';
    await carregarHorariosDisponiveis();
  }

  /// Carrega horários disponíveis para a data selecionada.
  Future<void> carregarHorariosDisponiveis() async {
    if (dataSelecionada.value == null) return;

    carregando.value = true;
    await Future.delayed(Duration(milliseconds: 500));

    horariosDisponiveis.value =
        MockData.getHorariosDisponiveisPorData(dataSelecionada.value!);

    carregando.value = false;
  }

  /// Seleciona um horário.
  void selecionarHorario(String horario) {
    horarioSelecionado.value = horario;
  }

  /// Verifica se pode confirmar o agendamento.
  bool get podeConfirmar =>
      dataSelecionada.value != null && horarioSelecionado.value.isNotEmpty;

  /// Confirma o agendamento.
  Future<void> confirmarAgendamento() async {
    if (!podeConfirmar) return;

    carregando.value = true;
    await Future.delayed(Duration(seconds: 1));
    carregando.value = false;
  }

  /// Confirma o reagendamento.
  Future<void> confirmarReagendamento() async {
    if (!podeConfirmar) return;

    carregando.value = true;
    await Future.delayed(Duration(seconds: 1));
    carregando.value = false;
  }

  /// Navega para a próxima página.
  void proximaPagina() {
    if (paginaAtual.value < 2) {
      paginaAtual.value++;
      pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Navega para a página anterior.
  void paginaAnterior() {
    if (paginaAtual.value > 0) {
      paginaAtual.value--;
      pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
