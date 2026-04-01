import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/medicos/perfil/perfil_medico_view.dart';
import 'package:abely/features/core_features/agendamentos/agendar/agendar_consulta_view.dart';
import 'package:abely/features/inner_features/home/home_controller.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da aba Favoritos.
class FavoritosController extends GetxController {
  final carregando = true.obs;
  final medicos_favoritos = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    carregar_favoritos();
  }

  /// Carrega médicos favoritos do mock data.
  Future<void> carregar_favoritos() async {
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    medicos_favoritos.value = MockData.getMedicosFavoritos();

    carregando.value = false;
  }

  /// Remove médico dos favoritos.
  void remover_favorito(String medicoId) {
    MockData.toggle_favorito(medicoId);
    medicos_favoritos.value = MockData.getMedicosFavoritos();
  }

  /// Navega para perfil do médico.
  void navegar_para_perfil_medico(String medicoId) {
    Get.to(
      () => const PerfilMedicoView(),
      arguments: medicoId,
    );
  }

  /// Navega para agendamento de consulta.
  void navegar_para_agendamento(String medicoId) {
    Get.to(
      () => const AgendarConsultaView(),
      arguments: medicoId,
    );
  }

  /// Navega para aba Profissionais.
  void navegar_para_profissionais() {
    try {
      final homeController = Get.find<HomeController>();
      homeController.mudar_aba(1); // índice 1 = aba Profissionais
    } catch (e) {
      // fallback silencioso se HomeController não estiver registrado
    }
  }
}
