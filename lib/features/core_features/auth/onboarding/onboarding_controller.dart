import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/features/core_features/auth/welcome/welcome_view.dart';

/// Controller para o fluxo de onboarding.
///
/// Gerencia a navegação entre as 3 páginas do onboarding e
/// controla quando o usuário completa ou pula o processo.
class OnboardingController extends GetxController {
  /// Controller do PageView.
  final pageController = PageController();

  /// Página atual (0, 1 ou 2).
  final paginaAtual = 0.obs;

  /// Flag indicando se o onboarding foi visto.
  final onboardingVisto = false.obs;

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  /// Muda para a próxima página ou finaliza o onboarding.
  void proximaPagina() {
    if (paginaAtual.value < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finalizarOnboarding();
    }
  }

  /// Atualiza a página atual quando o usuário arrasta.
  void mudarPagina(int pagina) {
    paginaAtual.value = pagina;
  }

  /// Pula o onboarding e vai direto para a tela de boas-vindas.
  void pularOnboarding() {
    _finalizarOnboarding();
  }

  /// Finaliza o onboarding e navega para a tela de boas-vindas.
  ///
  /// CRÍTICO: Após onboarding, SEMPRE navegar para Welcome na primeira vez.
  /// Welcome é responsável por marcar sua própria flag de "visto".
  void _finalizarOnboarding() {
    // Marcar onboarding como visto (mock - em produção salvar no SharedPreferences)
    onboardingVisto.value = true;
    
    // IMPORTANTE: Navegar para Welcome, não para Login
    // Welcome aparece apenas uma vez e depois nunca mais
    Get.off(() => const WelcomeView());
  }
}