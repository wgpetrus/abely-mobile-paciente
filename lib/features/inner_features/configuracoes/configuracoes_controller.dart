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
    carregar_configuracoes();
  }

  /// Carrega configurações do mock data.
  void carregar_configuracoes() {
    final preferencias = MockData.usuario['preferencias'] as Map<String, dynamic>;
    notificacoes_push.value = preferencias['notificacoes'] ?? false;
    notificacoes_email.value = preferencias['emailMarketing'] ?? false;
  }

  /// Alterna notificações push.
  void alternar_notificacoes_push(bool valor) {
    notificacoes_push.value = valor;
    salvar_configuracao('notificacoes', valor);
  }

  /// Alterna notificações email.
  void alternar_notificacoes_email(bool valor) {
    notificacoes_email.value = valor;
    salvar_configuracao('emailMarketing', valor);
  }

  /// Salva configuração no mock data.
  void salvar_configuracao(String chave, dynamic valor) {
    final preferencias = MockData.usuario['preferencias'] as Map<String, dynamic>;
    preferencias[chave] = valor;
    AbelySnackbar.success('Configuração salva com sucesso');
  }

  /// Navega para seleção de idioma (futuro).
  void navegar_para_idioma() {
    AbelySnackbar.info('Seleção de idioma em breve');
  }

  /// Navega para seleção de tema (futuro).
  void navegar_para_tema() {
    AbelySnackbar.info('Seleção de tema em breve');
  }

  /// Navega para configurações de privacidade (futuro).
  void navegar_para_privacidade() {
    AbelySnackbar.info('Configurações de privacidade em breve');
  }
}
