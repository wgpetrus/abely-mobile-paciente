import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/inner_features/agendamentos/schedule/scheduleappointment_view.dart';

/// Gerencia o estado e fluxo da tela de perfil do médico.
class DoctorProfileController extends GetxController {
  final medicoId = ''.obs;
  final medico = Rx<Map<String, dynamic>?>(null);
  final carregando = true.obs;
  final isFavorito = false.obs;

  @override
  void onInit() {
    super.onInit();
    _carregarDadosMedico();
  }

  /// Carrega dados do médico por ID.
  void _carregarDadosMedico() {
    carregando.value = true;

    // Obter ID do médico dos argumentos de navegação
    final args = Get.arguments;
    if (args != null) {
      // aceita tanto String direta quanto Map com 'medicoId'
      if (args is String) {
        medicoId.value = args;
      } else if (args is Map && args.containsKey('medicoId')) {
        medicoId.value = args['medicoId'];
      }
    }

    // Carregar dados do médico
    medico.value = MockData.getMedicoById(medicoId.value);

    // Verificar se está nos favoritos
    if (medico.value != null) {
      isFavorito.value = MockData.isMedicoFavorito(medicoId.value);
    }

    carregando.value = false;
  }

  /// Toggle favorito do médico.
  void toggleFavorito() {
    if (medico.value == null) return;
    isFavorito.value = MockData.toggleFavorito(medicoId.value);
  }

  /// Navega para agendamento de consulta.
  void agendarConsulta() {
    if (medico.value == null) return;
    
    Get.to(
      () => const ScheduleAppointmentView(),
      arguments: medicoId.value,
    );
  }
}
