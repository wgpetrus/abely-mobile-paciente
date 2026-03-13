import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/inner_features/home/pages/appointmentdetails_view.dart';
import 'package:abely/features/inner_features/home/pages/consultationdetails_view.dart';
import 'package:abely/features/inner_features/home/pages/doctorprofile_view.dart';
import 'package:abely/features/inner_features/home/pages/searchdoctors_view.dart';
import 'package:abely/features/inner_features/home/home_controller.dart';
import 'package:abely/core/helpers/snackbar_service.dart';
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

    // simula delay de carregamento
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
      
      // Rota para tela apropriada baseada no status
      if (agendamento['status'] == 'concluido') {
        // Consulta realizada - mostra histórico com prescrições
        Get.to(
          () => const ConsultationDetailsView(),
          arguments: agendamento['id'],
        );
      } else {
        // Agendamento futuro - mostra detalhes do agendamento
        Get.to(
          () => const AppointmentDetailsView(),
          arguments: agendamento['id'],
        );
      }
    }
  }

  /// Navega para página de agendar consulta.
  void navegarParaAgendarConsulta() {
    Get.to(() => const SearchDoctorsView());
  }

  /// Navega para página de histórico.
  void navegarParaHistorico() {
    // muda para aba de agendamentos e seleciona histórico
    final homeController = Get.find<HomeController>();
    homeController.mudarAba(2); // índice da aba Agendamentos
  }

  /// Navega para página de emergência.
  void navegarParaEmergencia() {
    SnackbarService.info('Funcionalidade de emergência em breve');
  }

  /// Navega para perfil do médico.
  void navegarParaPerfilMedico(String medicoId) {
    Get.to(
      () => const DoctorProfileView(),
      arguments: medicoId,
    );
  }

  /// Toggle favorito do médico.
  void toggleFavorito(String medicoId) {
    final novoEstado = MockData.toggleFavorito(medicoId);
    
    // atualiza lista de médicos recomendados para refletir mudança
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
