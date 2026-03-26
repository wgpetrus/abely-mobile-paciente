import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/inner_features/agendamentos/detalhes/detalhes_agendamento_view.dart';
import 'package:abely/features/inner_features/consultas/detalhes/detalhes_consulta_view.dart';
import 'package:abely/features/inner_features/medicos/perfil/perfil_medico_view.dart';
import 'package:abely/features/inner_features/medicos/busca/buscar_medicos_view.dart';
import 'package:abely/features/inner_features/clinica/emergencia/emergencia_view.dart';
import 'package:abely/features/inner_features/home/home_controller.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da aba Início.
class InicioController extends GetxController {
  final carregando = true.obs;
  final proximoAgendamento = Rxn<Map<String, dynamic>>();
  final medicoProximoAgendamento = Rxn<Map<String, dynamic>>();
  final banners = <Map<String, dynamic>>[].obs;
  final medicosRecomendados = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    carregarDados();
  }

  /// Carrega dados mockados para a tela inicial.
  Future<void> carregarDados() async {
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    proximoAgendamento.value = MockData.getProximoAgendamento();
    if (proximoAgendamento.value != null) {
      medicoProximoAgendamento.value =
          MockData.getMedicoById(proximoAgendamento.value!['medicoId']);
    }

    banners.value = MockData.banners;
    medicosRecomendados.value = MockData.getMedicosRecomendados();

    carregando.value = false;
  }

  /// Navega para detalhes do próximo agendamento baseado no status.
  void navegarParaDetalhesAgendamento() {
    if (proximoAgendamento.value != null) {
      final agendamento = proximoAgendamento.value!;
      
      if (agendamento['status'] == 'concluido') {
        Get.to(
          () => const DetalhesConsultaView(),
          arguments: agendamento['id'],
        );
      } else {
        Get.to(
          () => const DetalhesAgendamentoView(),
          arguments: agendamento['id'],
        );
      }
    }
  }

  /// Navega para página de agendar consulta.
  void navegarParaAgendarConsulta() {
    Get.to(() => const BuscarMedicosView());
  }

  /// Navega para página de histórico.
  void navegarParaHistorico() {
    final homeController = Get.find<HomeController>();
    homeController.mudarAba(2);
  }

  /// Navega para página de emergência.
  void navegarParaEmergencia() {
    Get.to(() => const EmergenciaView());
  }

  /// Navega para perfil do médico.
  void navegarParaPerfilMedico(String medicoId) {
    Get.to(
      () => const PerfilMedicoView(),
      arguments: medicoId,
    );
  }

  /// Toggle favorito do médico.
  void toggleFavorito(String medicoId) {
    final novoEstado = MockData.toggleFavorito(medicoId);
    
    final index = medicosRecomendados
        .indexWhere((medico) => medico['id'] == medicoId);
    if (index != -1) {
      medicosRecomendados[index] = {
        ...medicosRecomendados[index],
        'isFavorito': novoEstado,
      };
      medicosRecomendados.refresh();
    }
  }
}
