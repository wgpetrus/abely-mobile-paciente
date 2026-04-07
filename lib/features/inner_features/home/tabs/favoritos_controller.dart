import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/medicos/perfil/perfil_medico_view.dart';
import 'package:abely/features/core_features/agendamentos/agendar/agendar_consulta_view.dart';
import 'package:abely/features/inner_features/home/home_controller.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da aba Favoritos.
class FavoritosController extends GetxController {
  final is_loading = true.obs;
  final medicos_favoritos = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    carregarFavoritos();
  }

  /// Carrega médicos favoritos do mock data.
  Future<void> carregarFavoritos() async {
    is_loading.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    medicos_favoritos.value = MockData.getMedicosFavoritos();

    is_loading.value = false;
  }

  /// Remove médico dos favoritos.
  void removerFavorito(String medicoId) {
    MockData.toggleFavorito(medicoId);
    medicos_favoritos.value = MockData.getMedicosFavoritos();
  }

  /// Navega para perfil do médico.
  void navegarParaPerfilMedico(String medicoId) {
    Get.to(
      () => const PerfilMedicoView(),
      arguments: medicoId,
    );
  }

  /// Navega para agendamento de consulta.
  void navegarParaAgendamento(String medicoId) {
    Get.to(
      () => const AgendarConsultaView(),
      arguments: medicoId,
    );
  }

  /// Navega para aba Profissionais.
  void navegarParaProfissionais() {
    try {
      final homeController = Get.find<HomeController>();
      homeController.mudarAba(1); // índice 1 = aba Profissionais
    } catch (e) {
      // fallback silencioso se HomeController não estiver registrado
    }
  }
}
