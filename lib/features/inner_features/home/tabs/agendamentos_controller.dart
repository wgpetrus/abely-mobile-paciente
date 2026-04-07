import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/agendamentos/reagendar/reagendar_agendamento_view.dart';
import 'package:abely/features/core_features/agendamentos/detalhes/detalhes_agendamento_view.dart';
import 'package:abely/features/core_features/agendamentos/consultas/detalhes/detalhes_consulta_view.dart';
import 'package:abely/features/core_features/agendamentos/cancelar/cancelar_agendamento_view.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da aba Agendamentos.
class AgendamentosController extends GetxController {
  final is_loading = true.obs;
  final current_tab = 0.obs;
  final agendamentos_exibidos = <Map<String, dynamic>>[].obs;

  final abas = ['Próximos', 'Histórico', 'Cancelados'];

  @override
  void onInit() {
    super.onInit();
    carregarAgendamentos();
  }

  /// Carrega agendamentos do mock data.
  Future<void> carregarAgendamentos() async {
    is_loading.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    _filtrarPorAba();

    is_loading.value = false;
  }

  /// Muda aba e filtra agendamentos.
  void mudarAba(int indice) {
    current_tab.value = indice;
    _filtrarPorAba();
  }

  /// Filtra agendamentos por aba selecionada.
  void _filtrarPorAba() {
    switch (current_tab.value) {
      case 0: // Próximos
        agendamentos_exibidos.value =
            MockData.getAgendamentosByStatus('agendado');
        break;
      case 1: // Histórico
        agendamentos_exibidos.value =
            MockData.getAgendamentosByStatus('concluido');
        break;
      case 2: // Cancelados
        agendamentos_exibidos.value =
            MockData.getAgendamentosByStatus('cancelado');
        break;
    }
  }

  /// Cancela agendamento.
  Future<void> cancelarAgendamento(String agendamentoId) async {
    final agendamento = MockData.getAgendamentoById(agendamentoId);
    if (agendamento != null) {
      agendamento['status'] = 'cancelado';
      agendamento['motivoCancelamento'] = 'Cancelado pelo paciente';
      agendamento['canceladoPor'] = 'Paciente';
      agendamento['dataCancelamento'] = DateTime.now();

      _filtrarPorAba();
    }
  }

  /// Navega para reagendamento.
  void navegarParaReagendar(String agendamentoId) {
    final agendamento = MockData.getAgendamentoById(agendamentoId);
    if (agendamento == null) return;

    Get.to(
      () => const ReagendarAgendamentoView(),
      arguments: {
        'agendamentoId': agendamentoId,
        'medicoId': agendamento['medicoId'],
      },
    );
  }

  /// Navega para detalhes do agendamento ou consulta baseado no status.
  void navegarParaDetalhes(String agendamentoId) {
    final agendamento = MockData.getAgendamentoById(agendamentoId);
    if (agendamento == null) return;

    // Rota para tela apropriada baseada no status
    if (agendamento['status'] == 'concluido') {
      // Consulta realizada - mostra histórico com prescrições
      Get.to(
        () => const DetalhesConsultaView(),
        arguments: agendamentoId,
      );
    } else {
      // Agendamento futuro ou cancelado - mostra detalhes do agendamento
      Get.to(
        () => const DetalhesAgendamentoView(),
        arguments: agendamentoId,
      );
    }
  }

  /// Navega para cancelamento do agendamento.
  void navegarParaCancelar(String agendamentoId) {
    Get.to(
      () => const CancelarAgendamentoView(),
      arguments: agendamentoId,
    );
  }

  /// Retorna médico do agendamento.
  Map<String, dynamic>? obterMedicoDoAgendamento(String medicoId) {
    return MockData.getMedicoById(medicoId);
  }
}
