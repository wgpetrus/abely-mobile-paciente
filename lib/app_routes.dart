/// Rotas nomeadas do aplicativo.
///
/// Define as rotas principais para navegação com GetX.
/// Páginas de detalhes são navegadas diretamente com Get.to() sem rota nomeada.
///
/// IMPORTANTE: NÃO ADICIONAR OUTRAS ROTAS
/// Estas rotas são apenas constantes de referência conceitual.
/// O projeto usa navegação direta (Get.to, Get.off, Get.offAll) para flexibilidade.

class AppRoutes {
  /// Rota inicial (wrapper de verificação de estado).
  static const String wrapper = '/';

  /// Rota de seleção de idioma (primeira vez no app).
  static const String selectLanguage = '/select-language';

  /// Rota de autenticação (login/signup).
  static const String auth = '/auth';

  /// Rota principal do aplicativo (home com bottom navigation).
  static const String home = '/home';
}
