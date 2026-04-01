import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';

/// Gerencia o estado e fluxo da tela de contatos de emergência.
class EmergenciaController extends GetxController {
  final contatos = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    carregar_contatos();
  }

  /// Carrega os contatos de emergência do MockData.
  void carregar_contatos() {
    contatos.value = MockData.getContatosEmergencia();
  }

  /// Simula ligação para o telefone informado.
  void ligar(String telefone) {
    AbelySnackbar.info('Ligando para $telefone...');
  }

  /// Simula abertura do WhatsApp para o telefone informado.
  void abrir_whatsapp(String telefone) {
    AbelySnackbar.info('Abrindo WhatsApp...');
  }
}