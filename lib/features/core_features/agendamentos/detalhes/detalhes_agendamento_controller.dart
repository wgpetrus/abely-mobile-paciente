import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import '../reagendar/reagendar_agendamento_view.dart';

/// Gerencia o estado e fluxo da tela de detalhes do agendamento.
class DetalhesAgendamentoController extends GetxController {
  final is_loading = false.obs;
  final agendamento = Rxn<Map<String, dynamic>>();
  final medico = Rxn<Map<String, dynamic>>();
  final agendamento_id = ''.obs;

  @override
  void onInit() {
    super.onInit();
    final id = Get.arguments as String?;
    if (id != null) {
      carregarDetalhes(id);
    }
  }

  /// Carrega detalhes do agendamento do MockData.
  Future<void> carregarDetalhes(String id) async {
    agendamento_id.value = id;
    is_loading.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    agendamento.value = MockData.getAgendamentoById(id);
    
    if (agendamento.value != null) {
      final medico_id = agendamento.value!['medico_id'] as String;
      medico.value = MockData.getMedicoById(medico_id);
    }

    is_loading.value = false;
  }

  /// Navega para reagendamento.
  void navegarParaReagendar() {
    if (agendamento.value == null || medico.value == null) return;

    Get.to(
      () => const ReagendarAgendamentoView(),
      arguments: {
        'agendamento_id': agendamento_id.value,
        'medico_id': medico.value!['id'],
      },
    );
  }

  /// Navega para cancelamento (callback para view).
  void navegarParaCancelar() {
    // view vai chamar Get.to() com CancelarAgendamentoView
  }

  /// Navega para avaliação (callback para view).
  void navegarParaAvaliar() {
    // view vai chamar Get.to() com AvaliarAgendamentoView
  }
}
