import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/agendamentos/agendar/agendar_consulta_view.dart';

/// Gerencia o estado e fluxo da tela de perfil do médico.
class PerfilMedicoController extends GetxController {
  final medico_id = ''.obs;
  final medico = Rx<Map<String, dynamic>?>(null);
  final is_loading = true.obs;
  final is_favorited = false.obs;

  @override
  void onInit() {
    super.onInit();
    _carregarDadosMedico();
  }

  /// Carrega dados do médico por ID.
  void _carregarDadosMedico() {
    is_loading.value = true;

    final args = Get.arguments;
    if (args != null) {
      if (args is String) {
        medico_id.value = args;
      } else if (args is Map && args.containsKey('medico_id')) {
        medico_id.value = args['medico_id'];
      }
    }

    medico.value = MockData.getMedicoById(medico_id.value);

    if (medico.value != null) {
      is_favorited.value = MockData.is_medico_favorito(medico_id.value);
    }

    is_loading.value = false;
  }

  /// Toggle favorito do médico.
  void toggleFavorito() {
    if (medico.value == null) return;
    is_favorited.value = MockData.toggleFavorito(medico_id.value);
  }

  /// Navega para agendamento de consulta.
  void agendarConsulta() {
    if (medico.value == null) return;
    
    Get.to(
      () => const AgendarConsultaView(),
      arguments: medico_id.value,
    );
  }
}
