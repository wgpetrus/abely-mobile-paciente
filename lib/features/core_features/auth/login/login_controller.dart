import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:abely/core/helpers/snackbar_service.dart';
import 'package:abely/features/core_features/auth/helpers/auth_repository.dart';
import 'package:abely/features/core_features/auth/otp/otp_bottomsheet.dart';
import 'package:abely/features/inner_features/home/home_view.dart';

/// Gerencia o estado e fluxo da tela de login/signup.
class LoginController extends GetxController {
  final _authRepository = AuthRepository();

  final current_mode = 0.obs;
  
  final nomecompleto_controller = TextEditingController();
  final emaillogin_controller = TextEditingController();
  final emailsignup_controller = TextEditingController();
  final telefone_controller = TextEditingController();
  final datanascimento_controller = TextEditingController();
  final endereco_controller = TextEditingController();
  
  final formkey = GlobalKey<FormState>();
  final is_loading = false.obs;
  
  /// Verifica se está em modo de desenvolvimento
  bool get is_dev_mode {
    final modo_dev = dotenv.env['DEV_MODE']?.toLowerCase();
    return modo_dev == 'true';
  }
  
  /// Alterna entre modo Login e SignUp
  void onModeChange(int novoModo) {
    current_mode.value = novoModo;
    formkey.currentState?.reset();
  }
  
  /// Valida e submete o formulário de login
  Future<void> submeterLogin() async {
    if (!formkey.currentState!.validate()) {
      return;
    }

    is_loading.value = true;

    final resultado = await _authRepository.loginComEmail(
      emaillogin_controller.text.trim(),
    );

    is_loading.value = false;

    if (resultado.sucesso) {
      if (resultado.precisa_confirmacao) {
        SnackbarService.success('Código enviado para seu email!');
        
        if (Get.context != null) {
          await OtpBottomSheet.show(
            context: Get.context!,
            email: emaillogin_controller.text.trim(),
            current_mode: 0,
          );
        }
      } else {
        // login direto sem OTP (caso raro em Custom Auth Flow)
        // normalmente sempre requer confirmação OTP
        SnackbarService.success('Login realizado com sucesso!');
        // backend ainda não retorna informação se perfil está completo
        // quando implementar, navegar para Home ou Setup conforme perfil
      }
    } else {
      SnackbarService.error(resultado.mensagem_erro ?? 'Erro ao fazer login');
    }
  }
  
  /// Valida e submete o formulário de signup
  Future<void> submeterSignup() async {
    if (!formkey.currentState!.validate()) {
      return;
    }

    is_loading.value = true;

    final atributos = <String, String>{
      'name': nomecompleto_controller.text.trim(),
      'phone_number': telefone_controller.text.trim(),
      'birthdate': datanascimento_controller.text.trim(),
      'address': endereco_controller.text.trim(),
    };

    final resultado = await _authRepository.registrarComEmail(
      emailsignup_controller.text.trim(),
      atributos,
    );

    is_loading.value = false;

    if (resultado.sucesso) {
      SnackbarService.success('Código enviado para seu email!');
      
      if (Get.context != null) {
        await OtpBottomSheet.show(
          context: Get.context!,
          email: emailsignup_controller.text.trim(),
          current_mode: 1,
        );
      }
    } else {
      SnackbarService.error(resultado.mensagem_erro ?? 'Erro ao criar conta');
    }
  }
  
  /// Login com Google
  Future<void> loginComGoogle() async {
    // backend ainda não configurou provider Google no Cognito
    // aguardando configuração de OAuth Client ID no console AWS
    SnackbarService.info('Login com Google em desenvolvimento');
  }
  
  /// Login com Apple
  Future<void> loginComApple() async {
    // backend ainda não configurou provider Apple no Cognito
    // aguardando configuração de Service ID, Team ID e Key ID no console AWS
    SnackbarService.info('Login com Apple em desenvolvimento');
  }
  
  /// Login com Instagram
  Future<void> loginComInstagram() async {
    // backend ainda não configurou provider Facebook/Instagram no Cognito
    // aguardando configuração de App ID e App Secret no console AWS
    // Instagram usa a mesma API do Facebook
    SnackbarService.info('Login com Instagram em desenvolvimento');
  }

  /// Modo desenvolvedor - pula autenticação
  void entrarModoDesenvolvedor() {
    Get.offAll(() => const HomeView());
  }

  @override
  void onClose() {
    emaillogin_controller.dispose();
    nomecompleto_controller.dispose();
    emailsignup_controller.dispose();
    telefone_controller.dispose();
    datanascimento_controller.dispose();
    endereco_controller.dispose();
    super.onClose();
  }
}
