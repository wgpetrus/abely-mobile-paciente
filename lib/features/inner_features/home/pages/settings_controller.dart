import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/helpers/snackbar_service.dart';

/// Gerencia o estado e fluxo da tela de configurações.
class SettingsController extends GetxController {
  final notificacoesPush = false.obs;
  final notificacoesEmail = false.obs;

  @override
  void onInit() {
    super.onInit();
    carregarConfiguracoes();
  }

  /// Carrega configurações do mock data.
  void carregarConfiguracoes() {
    final preferencias = MockData.usuario['preferencias'] as Map<String, dynamic>;
    notificacoesPush.value = preferencias['notificacoes'] ?? false;
    notificacoesEmail.value = preferencias['emailMarketing'] ?? false;
  }

  /// Alterna notificações push.
  void alternarNotificacoesPush(bool valor) {
    notificacoesPush.value = valor;
    salvarConfiguracao('notificacoes', valor);
  }

  /// Alterna notificações email.
  void alternarNotificacoesEmail(bool valor) {
    notificacoesEmail.value = valor;
    salvarConfiguracao('emailMarketing', valor);
  }

  /// Salva configuração no mock data.
  void salvarConfiguracao(String chave, dynamic valor) {
    final preferencias = MockData.usuario['preferencias'] as Map<String, dynamic>;
    preferencias[chave] = valor;
    SnackbarService.success('Configuração salva com sucesso');
  }

  /// Navega para seleção de idioma (futuro).
  void navegarParaIdioma() {
    SnackbarService.info('Seleção de idioma em breve');
  }

  /// Navega para seleção de tema (futuro).
  void navegarParaTema() {
    SnackbarService.info('Seleção de tema em breve');
  }

  /// Navega para configurações de privacidade (futuro).
  void navegarParaPrivacidade() {
    SnackbarService.info('Configurações de privacidade em breve');
  }
}
