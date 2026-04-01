import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';

/// Gerencia o estado e fluxo da tela de localização da clínica.
class MapaClinicaController extends GetxController {
  /// Informações da clínica carregadas do MockData.
  final clinica = Rx<Map<String, dynamic>?>(null);

  /// Estado de carregamento dos dados.
  final carregando = false.obs;

  @override
  void onInit() {
    super.onInit();
    carregar_clinica();
  }

  /// Carrega informações da clínica do MockData.
  Future<void> carregar_clinica() async {
    carregando.value = true;
    
    // Simula carregamento com delay
    await Future.delayed(Duration(milliseconds: 500));
    
    clinica.value = MockData.getClinicaInfo();
    carregando.value = false;
  }

  /// Simula abertura do Google Maps com a localização da clínica.
  void abrir_google_maps() {
    AbelySnackbar.info('Abrindo Google Maps...');
  }

  /// Simula cópia do endereço da clínica para a área de transferência.
  void copiar_endereco() {
    AbelySnackbar.success('Endereço copiado!');
  }

  /// Simula ligação para a clínica.
  void ligar_clinica() {
    AbelySnackbar.info('Ligando para a clínica...');
  }
}