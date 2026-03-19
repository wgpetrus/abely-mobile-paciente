import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'package:abely/features/inner_features/home/home_view.dart';

/// Gerencia o estado e fluxo da tela de login.
class LoginController extends GetxController {
  final emailController = TextEditingController();
  final senhaController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  
  final _carregando = false.obs;
  bool get carregando => _carregando.value;

  /// Valida e submete o formulário de login.
  Future<void> aoSubmeter() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    _carregando.value = true;

    // mock: simula autenticação (sempre sucede)
    await Future.delayed(const Duration(seconds: 1));

    _carregando.value = false;

    AbelySnackbar.success('Login realizado com sucesso!');
    
    // Navega para home após login bem-sucedido
    Get.offAll(() => const HomeView());
  }

  @override
  void onClose() {
    emailController.dispose();
    senhaController.dispose();
    super.onClose();
  }
}
