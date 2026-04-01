import 'package:get/get.dart';
import 'package:abely/core/helpers/preferences_helper.dart';
import 'package:abely/features/core_features/auth/autenticar/entrar/login_view.dart';

/// Gerencia o estado e fluxo da tela de seleção de idioma.
class SelectLanguageController extends GetxController {
  final idioma_selecionado = 0.obs;
  
  // lista de idiomas disponíveis
  final idiomas = [
    {
      'nome': 'Português',
      'nomeNativo': 'Português',
      'flag': 'lib/assets/images/flags/brasil.png',
      'codigo': 'pt',
    },
    {
      'nome': 'Inglês',
      'nomeNativo': 'Inglês',
      'flag': 'lib/assets/images/flags/ingles.png',
      'codigo': 'en',
    },
    {
      'nome': 'Espanhol',
      'nomeNativo': 'Espanhol',
      'flag': 'lib/assets/images/flags/espanha.png',
      'codigo': 'es',
    },
  ];
  
  /// Seleciona um idioma pelo índice
  void selecionar_idioma(int indice) {
    idioma_selecionado.value = indice;
  }
  
  /// Salva o idioma selecionado e navega para Login
  Future<void> confirmar_idioma() async {
    final idioma = idiomas[idioma_selecionado.value];
    
    await PreferencesHelper.salvar_idioma_selecionado(idioma['codigo'] as String);
    await PreferencesHelper.marcar_idioma_configurado();
    
    // TODO: Integrar com sistema de i18n do GetX para aplicar idioma em todo o app
    // Aguardando definição de tradução no app
    
    Get.off(() => const LoginView());
  }
}
