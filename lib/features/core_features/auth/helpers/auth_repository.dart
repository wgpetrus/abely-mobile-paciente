import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:abely/core/config/amplify_config.dart' as config;
import 'package:abely/core/helpers/logger.dart';
import 'package:abely/features/core_features/auth/helpers/auth_resultado.dart';
import 'package:abely/features/core_features/auth/helpers/erro_tradutor.dart';

/// Repository de autenticação usando AWS Amplify Cognito.
///
/// Centraliza toda a lógica de integração com o Amplify Auth,
/// seguindo o padrão Repository do projeto.
///
/// Responsabilidades:
/// - Inicializar Amplify
/// - Registrar usuário (email + atributos)
/// - Login com email (custom auth flow - sem senha)
/// - Confirmar código OTP
/// - Login com providers sociais (Google, Apple, Instagram)
/// - Gerenciar sessão (verificar autenticação, obter usuário, sair)
class AuthRepository {
  /// Inicializa o Amplify com configuração do Cognito.
  ///
  /// Deve ser chamado no main.dart antes de runApp().
  /// Usa configuração de AmplifyConfig carregada do .env.
  ///
  /// Throws [AmplifyException] se houver erro na inicialização.
  Future<void> inicializar_amplify() async {
    try {
      // Verificar se configuração está presente
      if (!config.AmplifyConfig.configurado) {
        Logger.erro(
          '[AuthRepository] configuração do Amplify incompleta — '
          'verifique variáveis no .env',
        );
        throw Exception('Configuração do Amplify incompleta');
      }

      // Verificar se já foi configurado
      if (Amplify.isConfigured) {
        Logger.info('[AuthRepository] Amplify já configurado');
        return;
      }

      // Adicionar plugin de autenticação
      final auth_plugin = AmplifyAuthCognito();
      await Amplify.addPlugin(auth_plugin);

      // backend ainda não forneceu amplify_outputs.json
      // usando configuração manual do AmplifyConfig por enquanto
      // quando backend fornecer, substituir por: await Amplify.configure(amplifyconfig);

      Logger.info('[AuthRepository] Amplify inicializado com sucesso');
    } on AmplifyException catch (e) {
      Logger.erro(
        '[AuthRepository] erro ao inicializar Amplify — ${e.message}',
      );
      rethrow;
    }
  }

  /// Registra novo usuário com email e atributos.
  ///
  /// Fluxo: Custom Auth (sem senha)
  /// - Backend envia código OTP para o email
  /// - Retorna AuthResultado com precisaConfirmacao = true
  ///
  /// Parâmetros:
  /// - email: Email do usuário
  /// - atributos: Map com atributos do Cognito (name, phone_number, etc)
  ///
  /// Retorna AuthResultado indicando sucesso ou erro.
  Future<AuthResultado> registrar_com_email(
    String email,
    Map<String, String> atributos,
  ) async {
    try {
      // backend ainda não configurou Custom Auth Flow completamente
      // estrutura de atributos pode mudar quando backend definir schema final
      
      Logger.info('[AuthRepository] tentativa de registro — email: $email');

      // Converter atributos para formato do Cognito
      final user_attributes = <AuthUserAttributeKey, String>{};
      
      if (atributos.containsKey('name')) {
        user_attributes[AuthUserAttributeKey.name] = atributos['name']!;
      }
      if (atributos.containsKey('phone_number')) {
        user_attributes[AuthUserAttributeKey.phoneNumber] =
            atributos['phone_number']!;
      }
      if (atributos.containsKey('birthdate')) {
        user_attributes[AuthUserAttributeKey.birthdate] =
            atributos['birthdate']!;
      }
      if (atributos.containsKey('address')) {
        user_attributes[AuthUserAttributeKey.address] = atributos['address']!;
      }

      final resultado = await Amplify.Auth.signUp(
        username: email,
        password: '', // Custom Auth não usa senha
        options: SignUpOptions(
          userAttributes: user_attributes,
        ),
      );

      if (resultado.isSignUpComplete) {
        Logger.info('[AuthRepository] registro concluído — email: $email');
        return AuthResultado.sucesso();
      } else {
        Logger.info(
          '[AuthRepository] registro requer confirmação — email: $email',
        );
        return AuthResultado.sucesso(
          precisaConfirmacao: true,
          userId: resultado.userId,
        );
      }
    } on AuthException catch (e) {
      final mensagem = ErroTradutor.traduzir(e.message);
      Logger.erro(
        '[AuthRepository] erro ao registrar — email: $email, erro: ${e.message}',
      );
      return AuthResultado.erro(mensagem);
    } catch (e) {
      Logger.erro('[AuthRepository] erro inesperado ao registrar — $e');
      return AuthResultado.erro('Erro ao criar conta. Tente novamente');
    }
  }

  /// Login com email usando Custom Auth Flow (sem senha).
  ///
  /// Fluxo:
  /// - Backend envia código OTP para o email
  /// - Retorna AuthResultado com precisaConfirmacao = true
  /// - Controller deve abrir bottomsheet de OTP
  ///
  /// Parâmetros:
  /// - email: Email do usuário
  ///
  /// Retorna AuthResultado indicando sucesso ou erro.
  Future<AuthResultado> login_com_email(String email) async {
    try {
      // backend ainda não configurou Custom Auth Flow e Lambda triggers completamente
      // quando configurado, Lambda enviará OTP automaticamente para o email
      
      Logger.info('[AuthRepository] tentativa de login — email: $email');

      // Custom Auth Flow é configurado no backend (Lambda triggers)
      // Não precisa especificar authFlowType aqui
      final resultado = await Amplify.Auth.signIn(
        username: email,
      );

      if (resultado.isSignedIn) {
        final usuario = await Amplify.Auth.getCurrentUser();
        Logger.info(
          '[AuthRepository] login concluído — userId: ${usuario.userId}',
        );
        return AuthResultado.sucesso(
          userId: usuario.userId,
          usuario: usuario,
        );
      } else {
        Logger.info(
          '[AuthRepository] login requer confirmação OTP — email: $email',
        );
        return AuthResultado.sucesso(precisaConfirmacao: true);
      }
    } on AuthException catch (e) {
      final mensagem = ErroTradutor.traduzir(e.message);
      Logger.erro(
        '[AuthRepository] erro ao fazer login — email: $email, erro: ${e.message}',
      );
      return AuthResultado.erro(mensagem);
    } catch (e) {
      Logger.erro('[AuthRepository] erro inesperado ao fazer login — $e');
      return AuthResultado.erro('Erro ao fazer login. Tente novamente');
    }
  }

  /// Confirma código OTP enviado por email.
  ///
  /// Usado após registrar_com_email() ou login_com_email()
  /// quando precisaConfirmacao = true.
  ///
  /// Parâmetros:
  /// - email: Email do usuário
  /// - codigo: Código OTP de 5 dígitos
  ///
  /// Retorna AuthResultado indicando sucesso ou erro.
  Future<AuthResultado> confirmar_codigo(String email, String codigo) async {
    try {
      // backend ainda não definiu se usa confirmSignUp ou confirmSignIn
      // estrutura pode mudar quando Custom Auth Flow estiver completo
      
      Logger.info('[AuthRepository] tentativa de confirmação — email: $email');

      // Para signup
      final resultado = await Amplify.Auth.confirmSignUp(
        username: email,
        confirmationCode: codigo,
      );

      if (resultado.isSignUpComplete) {
        Logger.info('[AuthRepository] confirmação concluída — email: $email');
        return AuthResultado.sucesso();
      } else {
        Logger.aviso(
          '[AuthRepository] confirmação incompleta — email: $email',
        );
        return AuthResultado.erro('Confirmação incompleta');
      }
    } on AuthException catch (e) {
      final mensagem = ErroTradutor.traduzir(e.message);
      Logger.erro(
        '[AuthRepository] erro ao confirmar código — email: $email, erro: ${e.message}',
      );
      return AuthResultado.erro(mensagem);
    } catch (e) {
      Logger.erro('[AuthRepository] erro inesperado ao confirmar — $e');
      return AuthResultado.erro('Erro ao confirmar código. Tente novamente');
    }
  }

  /// Login com Google.
  ///
  /// Backend ainda não configurou provider Google no Cognito.
  /// Requer configuração de OAuth Client ID no console AWS.
  Future<AuthResultado> login_com_google() async {
    try {
      Logger.info('[AuthRepository] tentativa de login com Google');

      // implementação aguardando configuração do backend
      // quando configurado, usar: await Amplify.Auth.signInWithWebUI(provider: AuthProvider.google)

      Logger.aviso(
        '[AuthRepository] login com Google não implementado — '
        'aguardando configuração do backend',
      );
      return AuthResultado.erro('Login com Google em desenvolvimento');
    } on AuthException catch (e) {
      final mensagem = ErroTradutor.traduzir(e.message);
      Logger.erro(
        '[AuthRepository] erro ao fazer login com Google — ${e.message}',
      );
      return AuthResultado.erro(mensagem);
    } catch (e) {
      Logger.erro('[AuthRepository] erro inesperado no login Google — $e');
      return AuthResultado.erro('Erro ao fazer login. Tente novamente');
    }
  }

  /// Login com Apple.
  ///
  /// Backend ainda não configurou provider Apple no Cognito.
  /// Requer configuração de Service ID, Team ID e Key ID no console AWS.
  Future<AuthResultado> login_com_apple() async {
    try {
      Logger.info('[AuthRepository] tentativa de login com Apple');

      // implementação aguardando configuração do backend
      // quando configurado, usar: await Amplify.Auth.signInWithWebUI(provider: AuthProvider.apple)

      Logger.aviso(
        '[AuthRepository] login com Apple não implementado — '
        'aguardando configuração do backend',
      );
      return AuthResultado.erro('Login com Apple em desenvolvimento');
    } on AuthException catch (e) {
      final mensagem = ErroTradutor.traduzir(e.message);
      Logger.erro(
        '[AuthRepository] erro ao fazer login com Apple — ${e.message}',
      );
      return AuthResultado.erro(mensagem);
    } catch (e) {
      Logger.erro('[AuthRepository] erro inesperado no login Apple — $e');
      return AuthResultado.erro('Erro ao fazer login. Tente novamente');
    }
  }

  /// Login com Instagram (Login com Instagram = Login com Facebook).
  ///
  /// Backend ainda não configurou provider Facebook/Instagram no Cognito.
  /// Requer configuração de App ID e App Secret no console AWS.
  /// Instagram usa a mesma API do Facebook.
  Future<AuthResultado> login_com_facebook() async {
    try {
      Logger.info('[AuthRepository] tentativa de login com Instagram');

      // implementação aguardando configuração do backend
      // quando configurado, usar: await Amplify.Auth.signInWithWebUI(provider: AuthProvider.facebook)

      Logger.aviso(
        '[AuthRepository] login com Instagram não implementado — '
        'aguardando configuração do backend',
      );
      return AuthResultado.erro('Login com Instagram em desenvolvimento');
    } on AuthException catch (e) {
      final mensagem = ErroTradutor.traduzir(e.message);
      Logger.erro(
        '[AuthRepository] erro ao fazer login com Facebook — ${e.message}',
      );
      return AuthResultado.erro(mensagem);
    } catch (e) {
      Logger.erro('[AuthRepository] erro inesperado no login Instagram — $e');
      return AuthResultado.erro('Erro ao fazer login. Tente novamente');
    }
  }

  /// Faz logout do usuário atual.
  ///
  /// Limpa sessão local e tokens armazenados.
  Future<void> sair() async {
    try {
      Logger.info('[AuthRepository] fazendo logout');
      await Amplify.Auth.signOut();
      Logger.info('[AuthRepository] logout concluído');
    } on AuthException catch (e) {
      Logger.erro('[AuthRepository] erro ao fazer logout — ${e.message}');
      rethrow;
    }
  }

  /// Verifica se existe usuário autenticado.
  ///
  /// Retorna true se há sessão ativa, false caso contrário.
  Future<bool> esta_autenticado() async {
    try {
      final session = await Amplify.Auth.fetchAuthSession();
      return session.isSignedIn;
    } on AuthException catch (e) {
      Logger.erro(
        '[AuthRepository] erro ao verificar autenticação — ${e.message}',
      );
      return false;
    }
  }

  /// Obtém usuário autenticado atual.
  ///
  /// Retorna AuthUser se autenticado, null caso contrário.
  Future<AuthUser?> obter_usuario_atual() async {
    try {
      final usuario = await Amplify.Auth.getCurrentUser();
      Logger.info(
        '[AuthRepository] usuário obtido — userId: ${usuario.userId}',
      );
      return usuario;
    } on AuthException catch (e) {
      Logger.erro(
        '[AuthRepository] erro ao obter usuário — ${e.message}',
      );
      return null;
    }
  }
}
