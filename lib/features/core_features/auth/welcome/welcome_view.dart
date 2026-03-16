import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/features/core_features/auth/authenticate/login/login_view.dart';
import 'package:abely/features/core_features/auth/authenticate/register/register_view.dart';

/// Tela de boas-vindas com opções de login e cadastro.
///
/// CRÍTICO: Esta tela aparece APENAS no primeiro uso do app.
/// Usos subsequentes devem ir diretamente para a tela de Login.
class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // Logo do app centralizado
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Get.theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    'ABELY',
                    style: Get.textTheme.headlineMedium?.copyWith(
                      color: Get.theme.semanticColors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // Botão Entrar
              AbelyButton.primary(
                text: 'Entrar',
                onPressed: () {
                  _marcarWelcomeComoVisto();
                  Get.offAll(() => const LoginView());
                },
                fullWidth: true,
              ),

              AbelySpacer.medium(),

              // Botão Criar conta
              AbelyButton.secondary(
                text: 'Criar conta',
                onPressed: () {
                  _marcarWelcomeComoVisto();
                  Get.offAll(() => const RegisterView());
                },
                fullWidth: true,
              ),

              AbelySpacer.large(),
            ],
          ),
        ),
      ),
    );
  }

  /// Mock: marca welcome como visto (flag persistente).
  ///
  /// CRÍTICO: Esta flag deve ser persistente para garantir que Welcome
  /// nunca mais apareça após a primeira visualização.
  /// 
  /// Implementação futura: salvar flag em SharedPreferences.
  /// Após primeira exibição, usuário vai diretamente para Login.
  void _marcarWelcomeComoVisto() {
    // Mock: simula salvamento de flag persistente
    // Implementação futura com SharedPreferences:
    // SharedPreferences.getInstance().then((prefs) => 
    //   prefs.setBool('welcome_seen', true));
    
    // IMPORTANTE: Esta flag deve ser verificada no WrapperController
    // para garantir que Welcome não apareça novamente
  }
}
