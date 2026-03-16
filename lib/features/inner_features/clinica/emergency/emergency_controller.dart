import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/helpers/snackbar_service.dart';

/// Gerencia o estado e fluxo da tela de contatos de emergência.
class EmergencyController extends GetxController {
  final contatos = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    carregarContatos();
  }

  /// Carrega os contatos de emergência do MockData.
  void carregarContatos() {
    contatos.value = MockData.getContatosEmergencia();
  }

  /// Simula ligação para o telefone informado.
  void ligar(String telefone) {
    SnackbarService.info('Ligando para $telefone...');
  }

  /// Simula abertura do WhatsApp para o telefone informado.
  void abrirWhatsApp(String telefone) {
    SnackbarService.info('Abrindo WhatsApp...');
  }
}