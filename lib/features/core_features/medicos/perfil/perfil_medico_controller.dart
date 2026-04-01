import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/agendamentos/agendar/agendar_consulta_view.dart';

/// Gerencia o estado e fluxo da tela de perfil do médico.
class PerfilMedicoController extends GetxController {
  final medico_id = ''.obs;
  final medico = Rx<Map<String, dynamic>?>(null);
  final carregando = true.obs;
  final esta_favoritado = false.obs;

  @override
  void onInit() {
    super.onInit();
    _carregar_dados_medico();
  }

  /// Carrega dados do médico por ID.
  void _carregar_dados_medico() {
    carregando.value = true;

    // Obter ID do médico dos argumentos de navegação
    final args = Get.arguments;
    if (args != null) {
      // aceita tanto String direta quanto Map com 'medico_id'
      if (args is String) {
        medico_id.value = args;
      } else if (args is Map && args.containsKey('medico_id')) {
        medico_id.value = args['medico_id'];
      }
    }

    // Carregar dados do médico
    medico.value = MockData.getMedicoById(medico_id.value);

    // Verificar se está nos favoritos
    if (medico.value != null) {
      esta_favoritado.value = MockData.is_medico_favorito(medico_id.value);
    }

    carregando.value = false;
  }

  /// Toggle favorito do médico.
  void toggle_favorito() {
    if (medico.value == null) return;
    esta_favoritado.value = MockData.toggle_favorito(medico_id.value);
  }

  /// Navega para agendamento de consulta.
  void agendar_consulta() {
    if (medico.value == null) return;
    
    Get.to(
      () => const AgendarConsultaView(),
      arguments: medico_id.value,
    );
  }
}
