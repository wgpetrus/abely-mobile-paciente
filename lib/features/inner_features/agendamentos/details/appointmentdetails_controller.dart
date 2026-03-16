import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o estado e fluxo da tela de detalhes do agendamento.
class AppointmentDetailsController extends GetxController {
  final carregando = false.obs;
  final agendamento = Rxn<Map<String, dynamic>>();
  final medico = Rxn<Map<String, dynamic>>();
  final agendamentoId = ''.obs;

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
    agendamentoId.value = id;
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    agendamento.value = MockData.getAgendamentoById(id);
    
    if (agendamento.value != null) {
      final medicoId = agendamento.value!['medicoId'] as String;
      medico.value = MockData.getMedicoById(medicoId);
    }

    carregando.value = false;
  }

  /// Navega para reagendamento (callback para view).
  void navegarParaReagendar() {
    // view vai chamar Get.to() com RescheduleAppointmentView
  }

  /// Navega para cancelamento (callback para view).
  void navegarParaCancelar() {
    // view vai chamar Get.to() com CancelAppointmentView
  }

  /// Navega para avaliação (callback para view).
  void navegarParaAvaliar() {
    // view vai chamar Get.to() com AppointmentRatingView
  }
}
