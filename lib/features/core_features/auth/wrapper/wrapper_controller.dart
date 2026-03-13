import 'package:get/get.dart';
import 'package:abely/features/core_features/auth/onboarding/onboarding_view.dart';
import 'package:abely/features/core_features/auth/welcome/welcome_view.dart';
import 'package:abely/features/core_features/auth/authenticate/login/login_view.dart';
import 'package:abely/features/inner_features/perfil/setup/setup_view.dart';
import 'package:abely/features/inner_features/home/home_view.dart';

/// Gerencia o estado e fluxo da tela de wrapper (checkpoint inicial).
///
/// Verifica o estado do usuário e navega para a rota apropriada:
/// - Onboarding não visto -> navega para Onboarding
/// - Não autenticado -> navega para Login
/// - Perfil incompleto -> navega para /setup
/// - Tudo completo -> navega para /home
class WrapperController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _verificarEstadoUsuario();
  }

  /// Verifica o estado do usuário e navega para a rota apropriada
  Future<void> _verificarEstadoUsuario() async {
    // delay para simular verificação
    await Future.delayed(const Duration(seconds: 2));

    // verifica se usuário viu onboarding
    final viuOnboarding = await _verificarOnboardingVisto();
    if (!viuOnboarding) {
      Get.off(() => const OnboardingView());
      return;
    }

    // verifica se usuário viu welcome (apenas primeira vez após onboarding)
    final viuWelcome = await _verificarWelcomeVisto();
    if (!viuWelcome) {
      Get.off(() => const WelcomeView());
      return;
    }

    // verifica se usuário está autenticado
    final autenticado = await _verificarAutenticacao();
    if (!autenticado) {
      Get.offAll(() => const LoginView());
      return;
    }

    // verifica se perfil está completo
    final perfilCompleto = await _verificarPerfilCompleto();
    if (!perfilCompleto) {
      Get.offAll(() => const SetupView());
      return;
    }

    // navega para home
    Get.offAll(() => const HomeView());
  }

  /// Verifica se usuário já viu o onboarding
  /// Mock: retorna false na primeira execução
  Future<bool> _verificarOnboardingVisto() async {
    // mock: sempre retorna false para demonstração
    return false;
  }

  /// Verifica se usuário já viu a tela de Welcome
  /// Mock: retorna false na primeira execução após onboarding
  /// 
  /// CRÍTICO: Welcome deve aparecer APENAS uma vez após o onboarding.
  /// Implementação futura: verificar flag em SharedPreferences.
  Future<bool> _verificarWelcomeVisto() async {
    // mock: sempre retorna false para demonstração
    // Implementação futura:
    // final prefs = await SharedPreferences.getInstance();
    // return prefs.getBool('welcome_seen') ?? false;
    return false;
  }

  /// Verifica se usuário está autenticado
  /// Mock: retorna false
  Future<bool> _verificarAutenticacao() async {
    // mock: sempre retorna false para demonstração
    return false;
  }

  /// Verifica se perfil do usuário está completo
  /// Mock: retorna false
  Future<bool> _verificarPerfilCompleto() async {
    // mock: sempre retorna false para demonstração
    return false;
  }
}
