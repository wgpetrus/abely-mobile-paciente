import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:abely/core/helpers/snackbar_service.dart';
import 'package:abely/features/core_features/auth/helpers/auth_repository.dart';
import 'package:abely/features/core_features/auth/autenticar/otp/otp_bottomsheet.dart';
import 'package:abely/features/inner_features/home/home_view.dart';

/// Gerencia o estado e fluxo da tela de login/signup.
class LoginController extends GetxController {
  final _authRepository = AuthRepository();
  
  final modo_atual = 0.obs;
  
  final email_login_controller = TextEditingController();
  
  final nome_completo_controller = TextEditingController();
  final email_signup_controller = TextEditingController();
  final telefone_controller = TextEditingController();
  final data_nascimento_controller = TextEditingController();
  final endereco_controller = TextEditingController();
  
  final form_key = GlobalKey<FormState>();
  final carregando = false.obs;
  
  /// Verifica se está em modo de desenvolvimento
  bool get modo_desenvolvimento {
    final dev_mode = dotenv.env['DEV_MODE']?.toLowerCase();
    return dev_mode == 'true';
  }
  
  /// Alterna entre modo Login e SignUp
  void alternar_modo(int novoModo) {
    modo_atual.value = novoModo;
    form_key.currentState?.reset();
  }
  
  /// Valida e submete o formulário de login
  Future<void> ao_submeter_login() async {
    if (!form_key.currentState!.validate()) {
      return;
    }

    carregando.value = true;

    final resultado = await _authRepository.login_com_email(
      email_login_controller.text.trim(),
    );

    carregando.value = false;

    if (resultado.sucesso) {
      if (resultado.precisaConfirmacao) {
        SnackbarService.success('Código enviado para seu email!');
        
        if (Get.context != null) {
          await OtpBottomSheet.show(
            context: Get.context!,
            email: email_login_controller.text.trim(),
            modoAtual: 0,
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
      SnackbarService.error(resultado.mensagemErro ?? 'Erro ao fazer login');
    }
  }
  
  /// Valida e submete o formulário de signup
  Future<void> ao_submeter_signup() async {
    if (!form_key.currentState!.validate()) {
      return;
    }

    carregando.value = true;

    // Montar atributos do usuário
    final atributos = <String, String>{
      'name': nome_completo_controller.text.trim(),
      'phone_number': telefone_controller.text.trim(),
      'birthdate': data_nascimento_controller.text.trim(),
      'address': endereco_controller.text.trim(),
    };

    final resultado = await _authRepository.registrar_com_email(
      email_signup_controller.text.trim(),
      atributos,
    );

    carregando.value = false;

    if (resultado.sucesso) {
      SnackbarService.success('Código enviado para seu email!');
      
      if (Get.context != null) {
        await OtpBottomSheet.show(
          context: Get.context!,
          email: email_signup_controller.text.trim(),
          modoAtual: 1,
        );
      }
    } else {
      SnackbarService.error(resultado.mensagemErro ?? 'Erro ao criar conta');
    }
  }
  
  /// Login com Google
  Future<void> login_com_google() async {
    // backend ainda não configurou provider Google no Cognito
    // aguardando configuração de OAuth Client ID no console AWS
    SnackbarService.info('Login com Google em desenvolvimento');
  }
  
  /// Login com Apple
  Future<void> login_com_apple() async {
    // backend ainda não configurou provider Apple no Cognito
    // aguardando configuração de Service ID, Team ID e Key ID no console AWS
    SnackbarService.info('Login com Apple em desenvolvimento');
  }
  
  /// Login com Instagram
  Future<void> login_com_instagram() async {
    // backend ainda não configurou provider Facebook/Instagram no Cognito
    // aguardando configuração de App ID e App Secret no console AWS
    // Instagram usa a mesma API do Facebook
    SnackbarService.info('Login com Instagram em desenvolvimento');
  }

  /// Modo desenvolvedor - pula autenticação
  void entrar_modo_desenvolvedor() {
    Get.offAll(() => const HomeView());
  }

  @override
  void onClose() {
    email_login_controller.dispose();
    nome_completo_controller.dispose();
    email_signup_controller.dispose();
    telefone_controller.dispose();
    data_nascimento_controller.dispose();
    endereco_controller.dispose();
    super.onClose();
  }
}
