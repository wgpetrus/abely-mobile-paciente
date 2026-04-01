import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/agendamentos/reagendar/reagendar_agendamento_view.dart';
import 'package:abely/features/core_features/agendamentos/detalhes/detalhes_agendamento_view.dart';
import 'package:abely/features/core_features/agendamentos/consultas/detalhes/detalhes_consulta_view.dart';
import 'package:abely/features/core_features/agendamentos/cancelar/cancelar_agendamento_view.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da aba Agendamentos.
class AgendamentosController extends GetxController {
  final carregando = true.obs;
  final aba_atual = 0.obs;
  final agendamentos_exibidos = <Map<String, dynamic>>[].obs;

  final abas = ['Próximos', 'Histórico', 'Cancelados'];

  @override
  void onInit() {
    super.onInit();
    carregar_agendamentos();
  }

  /// Carrega agendamentos do mock data.
  Future<void> carregar_agendamentos() async {
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    _filtrar_por_aba();

    carregando.value = false;
  }

  /// Muda aba e filtra agendamentos.
  void mudar_aba(int indice) {
    aba_atual.value = indice;
    _filtrar_por_aba();
  }

  /// Filtra agendamentos por aba selecionada.
  void _filtrar_por_aba() {
    switch (aba_atual.value) {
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
  Future<void> cancelar_agendamento(String agendamentoId) async {
    final agendamento = MockData.getAgendamentoById(agendamentoId);
    if (agendamento != null) {
      agendamento['status'] = 'cancelado';
      agendamento['motivoCancelamento'] = 'Cancelado pelo paciente';
      agendamento['canceladoPor'] = 'Paciente';
      agendamento['dataCancelamento'] = DateTime.now();

      _filtrar_por_aba();
    }
  }

  /// Navega para reagendamento.
  void navegar_para_reagendar(String agendamentoId) {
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
  void navegar_para_detalhes(String agendamentoId) {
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
  void navegar_para_cancelar(String agendamentoId) {
    Get.to(
      () => const CancelarAgendamentoView(),
      arguments: agendamentoId,
    );
  }

  /// Retorna médico do agendamento.
  Map<String, dynamic>? obter_medico_do_agendamento(String medicoId) {
    return MockData.getMedicoById(medicoId);
  }
}
