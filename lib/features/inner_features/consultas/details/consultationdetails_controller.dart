import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/inner_features/agendamentos/schedule/scheduleappointment_view.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';

/// Gerencia o estado e fluxo da tela de detalhes da consulta realizada.
class ConsultationDetailsController extends GetxController {
  final carregando = false.obs;
  final Rx<Map<String, dynamic>?> agendamento = Rx<Map<String, dynamic>?>(null);
  final Rx<Map<String, dynamic>?> medico = Rx<Map<String, dynamic>?>(null);

  String? agendamentoId;

  @override
  void onInit() {
    super.onInit();
    agendamentoId = Get.arguments as String?;
    if (agendamentoId != null) {
      carregarConsulta();
    }
  }

  /// Carrega dados da consulta realizada e médico associado.
  void carregarConsulta() {
    carregando.value = true;

    final agendamentoData = MockData.getAgendamentoById(agendamentoId!);
    if (agendamentoData != null) {
      agendamento.value = agendamentoData;
      final medicoData = MockData.getMedicoById(agendamentoData['medicoId']);
      medico.value = medicoData;
    }

    carregando.value = false;
  }

  /// Navega para agendamento com o mesmo médico.
  void agendarNovamente() {
    if (medico.value == null) return;

    Get.to(() => const ScheduleAppointmentView(), arguments: medico.value!['id']);
  }

  /// Abre avaliação da consulta (implementação futura).
  void avaliarConsulta() {
    // TODO: Implementar tela de avaliação
    AbelySnackbar.info('Funcionalidade de avaliação será implementada em breve');
  }

  /// Visualiza receita completa (implementação futura).
  void verReceita() {
    // TODO: Implementar visualização de receita
    AbelySnackbar.info('Visualização de receita será implementada em breve');
  }
}