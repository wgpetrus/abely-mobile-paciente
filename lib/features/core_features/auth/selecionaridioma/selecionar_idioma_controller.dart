import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:abely/features/core_features/auth/autenticar/entrar/login_view.dart';

/// Gerencia o estado e fluxo da tela de seleção de idioma.
class SelectLanguageController extends GetxController {
  // TODO: Avaliar migração de GetStorage para SharedPreferences
  // GetStorage está sendo usado temporariamente, mas SharedPreferences é o package aprovado
  // Decisão pendente: manter GetStorage por performance ou migrar para SharedPreferences por padronização
  final _storage = GetStorage();
  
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
    
    await _storage.write('idioma_selecionado', idioma['codigo']);
    await _storage.write('idioma_configurado', true);
    
    // TODO: Integrar com sistema de i18n do GetX para aplicar idioma em todo o app
    // Aguardando definição de arquivos de tradução: Get.updateLocale(Locale(idioma['codigo']));
    
    Get.off(() => const LoginView());
  }
}
