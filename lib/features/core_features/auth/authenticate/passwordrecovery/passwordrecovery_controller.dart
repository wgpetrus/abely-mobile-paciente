import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';

/// Gerencia o estado e fluxo da tela de recuperação de senha.
class PasswordRecoveryController extends GetxController {
  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  
  final _carregando = false.obs;
  bool get carregando => _carregando.value;

  /// Valida e submete o formulário de recuperação de senha.
  Future<void> aoSubmeter() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    _carregando.value = true;

    // mock: simula envio de email (sempre sucede)
    await Future.delayed(const Duration(seconds: 1));

    _carregando.value = false;

    AbelySnackbar.success('Link de recuperação enviado para seu email!');
    
    // volta para login após sucesso
    Get.back();
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
