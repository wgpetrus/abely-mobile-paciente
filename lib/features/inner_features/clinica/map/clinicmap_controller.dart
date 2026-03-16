import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/helpers/snackbar_service.dart';

/// Gerencia o estado e fluxo da tela de localização da clínica.
class ClinicMapController extends GetxController {
  /// Informações da clínica carregadas do MockData.
  final clinica = Rx<Map<String, dynamic>?>(null);

  /// Estado de carregamento dos dados.
  final carregando = false.obs;

  @override
  void onInit() {
    super.onInit();
    carregarClinica();
  }

  /// Carrega informações da clínica do MockData.
  Future<void> carregarClinica() async {
    carregando.value = true;
    
    // Simula carregamento com delay
    await Future.delayed(Duration(milliseconds: 500));
    
    clinica.value = MockData.getClinicaInfo();
    carregando.value = false;
  }

  /// Simula abertura do Google Maps com a localização da clínica.
  void abrirGoogleMaps() {
    SnackbarService.info('Abrindo Google Maps...');
  }

  /// Simula cópia do endereço da clínica para a área de transferência.
  void copiarEndereco() {
    SnackbarService.success('Endereço copiado!');
  }

  /// Simula ligação para a clínica.
  void ligarClinica() {
    SnackbarService.info('Ligando para a clínica...');
  }
}