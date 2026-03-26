import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'package:abely/features/core_features/auth/authenticate/otp/otp_bottomsheet.dart';

/// Gerencia o estado e fluxo da tela de login/signup.
class LoginController extends GetxController {
  final modoAtual = 0.obs;
  
  final emailLoginController = TextEditingController();
  
  final nomeCompletoController = TextEditingController();
  final emailSignupController = TextEditingController();
  final telefoneController = TextEditingController();
  final dataNascimentoController = TextEditingController();
  final enderecoController = TextEditingController();
  
  final formKey = GlobalKey<FormState>();
  final _carregando = false.obs;
  bool get carregando => _carregando.value;
  
  /// Alterna entre modo Login e SignUp
  void alternarModo(int novoModo) {
    modoAtual.value = novoModo;
    formKey.currentState?.reset();
  }
  
  /// Valida e submete o formulário de login
  Future<void> aoSubmeterLogin() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    _carregando.value = true;

    // TODO: Integrar com backend para enviar email e receber código OTP
    // Aguardando definição da API de autenticação
    await Future.delayed(const Duration(seconds: 1));

    _carregando.value = false;

    AbelySnackbar.success('Código enviado para seu email!');
    
    if (Get.context != null) {
      await OtpBottomSheet.show(
        context: Get.context!,
        email: emailLoginController.text,
        modoAtual: 0,
      );
    }
  }
  
  /// Valida e submete o formulário de signup
  Future<void> aoSubmeterSignup() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    _carregando.value = true;

    // TODO: Integrar com backend para criar conta e enviar código OTP
    // Aguardando definição da API de registro
    await Future.delayed(const Duration(seconds: 1));

    _carregando.value = false;

    AbelySnackbar.success('Código enviado para seu email!');
    
    if (Get.context != null) {
      await OtpBottomSheet.show(
        context: Get.context!,
        email: emailSignupController.text,
        modoAtual: 1,
      );
    }
  }
  
  /// Login com Google
  Future<void> loginComGoogle() async {
    // TODO: Integrar com backend para login social com Google
    // Aguardando definição da API de autenticação social
    AbelySnackbar.info('Login com Google em desenvolvimento');
  }
  
  /// Login com Apple
  Future<void> loginComApple() async {
    // TODO: Integrar com backend para login social com Apple
    // Aguardando definição da API de autenticação social
    AbelySnackbar.info('Login com Apple em desenvolvimento');
  }
  
  /// Login com Instagram
  Future<void> loginComInstagram() async {
    // TODO: Integrar com backend para login social com Instagram/Facebook
    // Instagram usa a mesma API do Facebook - aguardando definição
    AbelySnackbar.info('Login com Instagram em desenvolvimento');
  }

  @override
  void onClose() {
    emailLoginController.dispose();
    nomeCompletoController.dispose();
    emailSignupController.dispose();
    telefoneController.dispose();
    dataNascimentoController.dispose();
    enderecoController.dispose();
    super.onClose();
  }
}
