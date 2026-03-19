import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'package:abely/features/inner_features/perfil/setup/setup_view.dart';

/// Gerencia o estado e fluxo da tela de cadastro.
class RegisterController extends GetxController {
  final emailController = TextEditingController();
  final senhaController = TextEditingController();
  final confirmarSenhaController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  
  final _carregando = false.obs;
  bool get carregando => _carregando.value;

  /// Valida e submete o formulário de cadastro.
  Future<void> aoSubmeter() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    _carregando.value = true;

    // mock: simula cadastro (sempre sucede)
    await Future.delayed(const Duration(seconds: 1));

    _carregando.value = false;

    AbelySnackbar.success('Cadastro realizado com sucesso!');
    
    Get.offAll(() => const SetupView());
  }

  @override
  void onClose() {
    emailController.dispose();
    senhaController.dispose();
    confirmarSenhaController.dispose();
    super.onClose();
  }
}
