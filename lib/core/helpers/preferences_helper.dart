import 'package:shared_preferences/shared_preferences.dart';

/// Helper centralizado para gerenciar preferências do app usando SharedPreferences.
///
/// Encapsula toda a lógica de persistência local de preferências,
/// fornecendo API tipada e consistente para o projeto.
class PreferencesHelper {
  static SharedPreferences? _prefs;

  /// Inicializa o SharedPreferences
  /// Deve ser chamado no main.dart antes de runApp
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Keys padronizadas
  static const _keyIdiomaConfigurado = 'idioma_configurado';
  static const _keyIdiomaSelecionado = 'idioma_selecionado';
  static const _keyTemaEscuro = 'is_dark_mode';

  // === IDIOMA ===

  /// Salva o código do idioma selecionado (ex: 'pt', 'en', 'es')
  static Future<bool> salvar_idioma_selecionado(String codigo) async {
    return await _prefs?.setString(_keyIdiomaSelecionado, codigo) ?? false;
  }

  /// Retorna o código do idioma selecionado ou null se não configurado
  static String? obter_idioma_selecionado() {
    return _prefs?.getString(_keyIdiomaSelecionado);
  }

  /// Marca que o idioma foi configurado pelo usuário
  static Future<bool> marcar_idioma_configurado() async {
    return await _prefs?.setBool(_keyIdiomaConfigurado, true) ?? false;
  }

  /// Verifica se o idioma já foi configurado
  static bool idioma_foi_configurado() {
    return _prefs?.getBool(_keyIdiomaConfigurado) ?? false;
  }

  // === TEMA ===

  /// Salva a preferência de tema escuro
  static Future<bool> salvar_tema_escuro(bool isDark) async {
    return await _prefs?.setBool(_keyTemaEscuro, isDark) ?? false;
  }

  /// Retorna se o tema escuro está ativo
  static bool obter_tema_escuro() {
    return _prefs?.getBool(_keyTemaEscuro) ?? false;
  }

  // === LIMPEZA ===

  /// Limpa todas as preferências (útil para logout)
  /// Mantém idioma configurado por padrão
  static Future<bool> limpar_preferencias({bool manterIdioma = true}) async {
    if (manterIdioma) {
      final idioma = obter_idioma_selecionado();
      final configurado = idioma_foi_configurado();
      
      await _prefs?.clear();
      
      if (configurado && idioma != null) {
        await salvar_idioma_selecionado(idioma);
        await marcar_idioma_configurado();
      }
      
      return true;
    }
    
    return await _prefs?.clear() ?? false;
  }
}
