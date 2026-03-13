import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/inputs/textfield_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/features/core_features/auth/authenticate/passwordrecovery/passwordrecovery_controller.dart';

/// Tela de recuperação de senha.
class PasswordRecoveryView extends StatelessWidget {
  const PasswordRecoveryView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PasswordRecoveryController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Recuperar Senha',
        showBackButton: true,
        onBack: () => Get.back(),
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
                
                Text(
                  'Digite seu email para receber o link de recuperação de senha',
                  style: Get.textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                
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
                
                AbelySpacer.large(),
                
                AbelyButton.primary(
                  text: 'Enviar link de recuperação',
                  onPressed: controller.aoSubmeter,
                  fullWidth: true,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
