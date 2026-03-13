import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/inputs/textfield_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/features/core_features/auth/authenticate/register/register_controller.dart';
import 'package:abely/features/core_features/auth/authenticate/login/login_view.dart';

/// Tela de cadastro do aplicativo.
class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Criar Conta',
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
                    if (value.length < 6) {
                      return 'Senha deve ter no mínimo 6 caracteres';
                    }
                    return null;
                  },
                ),
                
                AbelySpacer.medium(),
                
                AbelyTextField.password(
                  label: 'Confirmar Senha',
                  controller: controller.confirmarSenhaController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Confirmação de senha é obrigatória';
                    }
                    if (value != controller.senhaController.text) {
                      return 'Senhas não conferem';
                    }
                    return null;
                  },
                ),
                
                AbelySpacer.large(),
                
                AbelyButton.primary(
                  text: 'Cadastrar',
                  onPressed: controller.aoSubmeter,
                  fullWidth: true,
                ),
                
                AbelySpacer.medium(),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Já tem conta? ',
                      style: Get.textTheme.bodyMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        Get.off(() => const LoginView());
                      },
                      child: Text(
                        'Entrar',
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
