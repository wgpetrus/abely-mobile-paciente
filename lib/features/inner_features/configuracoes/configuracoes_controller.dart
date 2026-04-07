import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';

/// Gerencia o estado e fluxo da tela de configurações.
class ConfiguracoesController extends GetxController {
  final notificacoes_push = false.obs;
  final notificacoes_email = false.obs;

  @override
  void onInit() {
    super.onInit();
    carregarConfiguracoes();
  }

  /// Carrega configurações do mock data.
  void carregarConfiguracoes() {
    final preferencias = MockData.usuario['preferencias'] as Map<String, dynamic>;
    notificacoes_push.value = preferencias['notificacoes'] ?? false;
    notificacoes_email.value = preferencias['emailMarketing'] ?? false;
  }

  /// Alterna notificações push.
  void alternarNotificacoesPush(bool valor) {
    notificacoes_push.value = valor;
    salvarConfiguracao('notificacoes', valor);
  }

  /// Alterna notificações email.
  void alternarNotificacoesEmail(bool valor) {
    notificacoes_email.value = valor;
    salvarConfiguracao('emailMarketing', valor);
  }

  /// Salva configuração no mock data.
  void salvarConfiguracao(String chave, dynamic valor) {
    final preferencias = MockData.usuario['preferencias'] as Map<String, dynamic>;
    preferencias[chave] = valor;
    AbelySnackbar.success('Configuração salva com sucesso');
  }

  /// Navega para seleção de idioma (futuro).
  void navegarParaIdioma() {
    AbelySnackbar.info('Seleção de idioma em breve');
  }

  /// Navega para seleção de tema (futuro).
  void navegarParaTema() {
    AbelySnackbar.info('Seleção de tema em breve');
  }

  /// Navega para configurações de privacidade (futuro).
  void navegarParaPrivacidade() {
    AbelySnackbar.info('Configurações de privacidade em breve');
  }
}
