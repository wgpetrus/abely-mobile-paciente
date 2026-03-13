import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/inner_features/home/pages/reschedule_view.dart';
import 'package:abely/features/inner_features/home/pages/scheduleappointment_view.dart';
import 'package:abely/features/inner_features/home/pages/cancelappointment_view.dart';

/// Gerencia o estado e fluxo da tela de detalhes do agendamento.
class AppointmentDetailsController extends GetxController {
  final carregando = false.obs;
  final Rx<Map<String, dynamic>?> agendamento = Rx<Map<String, dynamic>?>(null);
  final Rx<Map<String, dynamic>?> medico = Rx<Map<String, dynamic>?>(null);

  String? agendamentoId;

  @override
  void onInit() {
    super.onInit();
    agendamentoId = Get.arguments as String?;
    if (agendamentoId != null) {
      carregarAgendamento();
    }
  }

  /// Carrega dados do agendamento e médico associado.
  void carregarAgendamento() {
    carregando.value = true;

    final agendamentoData = MockData.getAgendamentoById(agendamentoId!);
    if (agendamentoData != null) {
      agendamento.value = agendamentoData;
      final medicoData = MockData.getMedicoById(agendamentoData['medicoId']);
      medico.value = medicoData;
    }

    carregando.value = false;
  }

  /// Navega para tela de reagendamento.
  void reagendar() {
    if (agendamento.value == null || medico.value == null) return;

    Get.to(
      () => const RescheduleView(),
      arguments: {
        'agendamentoId': agendamentoId,
        'medicoId': medico.value!['id'],
      },
    );
  }

  /// Cancela o agendamento.
  Future<void> cancelarAgendamento() async {
    if (agendamento.value == null) return;

    carregando.value = true;

    await Future.delayed(Duration(milliseconds: 500));

    agendamento.value!['status'] = 'cancelado';
    agendamento.value!['motivoCancelamento'] = 'Cancelado pelo paciente';
    agendamento.value!['canceladoPor'] = 'Paciente';
    agendamento.value!['dataCancelamento'] = DateTime.now();

    carregando.value = false;
  }

  /// Navega para agendamento com o mesmo médico.
  void agendarNovamente() {
    if (medico.value == null) return;

    Get.to(() => const ScheduleAppointmentView(), arguments: medico.value!['id']);
  }

  /// Navega para tela de cancelamento.
  void navegarParaCancelar() {
    if (agendamentoId == null) return;

    Get.to(
      () => const CancelAppointmentView(),
      arguments: agendamentoId,
    );
  }
}
