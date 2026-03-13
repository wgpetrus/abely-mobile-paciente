/// Rotas nomeadas do aplicativo.
///
/// Define as rotas principais para navegação com GetX.
/// Páginas de detalhes são navegadas diretamente com Get.to() sem rota nomeada.

///IMPORTANTE: NÃO ADICIONAR OUTRAS ROTAS

class AppRoutes {
  /// Rota inicial (wrapper de verificação de estado).
  static const String wrapper = '/';

  /// Rota de onboarding (primeira vez no app).
  static const String onboarding = '/onboarding';

  /// Rota de autenticação.
  static const String auth = '/auth';

  /// Rota de configuração inicial do perfil.
  static const String setup = '/setup';

  /// Rota principal do aplicativo (home com bottom navigation).
  static const String home = '/home';
}
