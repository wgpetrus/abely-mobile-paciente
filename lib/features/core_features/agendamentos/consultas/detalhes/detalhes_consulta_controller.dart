import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/agendamentos/agendar/agendar_consulta_view.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';

/// Gerencia o estado e fluxo da tela de detalhes da consulta realizada.
class DetalhesConsultaController extends GetxController {
  final carregando = false.obs;
  final Rx<Map<String, dynamic>?> agendamento = Rx<Map<String, dynamic>?>(null);
  final Rx<Map<String, dynamic>?> medico = Rx<Map<String, dynamic>?>(null);

  String? agendamento_id;

  @override
  void onInit() {
    super.onInit();
    agendamento_id = Get.arguments as String?;
    if (agendamento_id != null) {
      carregar_consulta();
    }
  }

  /// Carrega dados da consulta realizada e médico associado.
  void carregar_consulta() {
    carregando.value = true;

    final agendamento_data = MockData.getAgendamentoById(agendamento_id!);
    if (agendamento_data != null) {
      agendamento.value = agendamento_data;
      final medico_data = MockData.getMedicoById(agendamento_data['medico_id']);
      medico.value = medico_data;
    }

    carregando.value = false;
  }

  /// Navega para agendamento com o mesmo médico.
  void agendar_novamente() {
    if (medico.value == null) return;

    Get.to(() => const AgendarConsultaView(), arguments: medico.value!['id']);
  }

  /// Abre avaliação da consulta (implementação futura).
  void avaliar_consulta() {
    // TODO: Implementar tela de avaliação
    AbelySnackbar.info('Funcionalidade de avaliação será implementada em breve');
  }

  /// Visualiza receita completa (implementação futura).
  void ver_receita() {
    // TODO: Implementar visualização de receita
    AbelySnackbar.info('Visualização de receita será implementada em breve');
  }
}