import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/inputs/textfield_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/features/core_features/auth/authenticate/login/login_controller.dart';
import 'package:abely/features/core_features/auth/authenticate/register/register_view.dart';
import 'package:abely/features/core_features/auth/authenticate/passwordrecovery/passwordrecovery_view.dart';

/// Tela de login do aplicativo.
class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Entrar',
        showBackButton: false,
      ),
      body: Obx(() {
        if (controller.carregando) {
          return AbelyLoading.fullScreen();
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AbelySpacer.large(),
                
                AbelyTextField.email(
                  label: 'Email',
                  controller: controller.emailController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email é obrigatório';
                    }
                    if (!GetUtils.isEmail(value)) {
                      return 'Email inválido';
                    }
                    return null;
                  },
                ),
                
                AbelySpacer.medium(),
                
                AbelyTextField.password(
                  label: 'Senha',
                  controller: controller.senhaController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Senha é obrigatória';
                    }
                    return null;
                  },
                ),
                
                AbelySpacer.small(),
                
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Get.to(() => const PasswordRecoveryView());
                    },
                    child: Text(
                      'Esqueci minha senha',
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: Get.theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ),
                
                AbelySpacer.medium(),
                
                AbelyButton.primary(
                  text: 'Entrar',
                  onPressed: controller.aoSubmeter,
                  fullWidth: true,
                ),
                
                AbelySpacer.medium(),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Não tem conta? ',
                      style: Get.textTheme.bodyMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        Get.off(() => const RegisterView());
                      },
                      child: Text(
                        'Criar conta',
                        style: Get.textTheme.bodyMedium?.copyWith(
                          color: Get.theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
