import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:abely/core/config/amplify_config.dart' as config;
import 'package:abely/core/helpers/logger.dart';
import 'package:abely/features/core_features/auth/helpers/autherrors_helper.dart';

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
  Future<void> inicializarAmplify() async {
    try {
      if (!config.AmplifyConfig.configurado) {
        Logger.erro(
          '[AuthRepository] configuração do Amplify incompleta — '
          'verifique variáveis no .env',
        );
        throw Exception('Configuração do Amplify incompleta');
      }

      if (Amplify.isConfigured) {
        Logger.info('[AuthRepository] Amplify já configurado');
        return;
      }

      final plugin_auth = AmplifyAuthCognito();
      await Amplify.addPlugin(plugin_auth);

      // configurando Amplify com estrutura manual do AmplifyConfig
      // TODO: quando backend fornecer amplify_outputs.json, substituir por:
      // import 'amplifyconfiguration.dart';
      // await Amplify.configure(amplifyconfig);
      await Amplify.configure(config.AmplifyConfig.amplifyConfiguration);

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
  /// - Retorna AuthResultado com precisa_confirmacao = true
  ///
  /// Parâmetros:
  /// - email: Email do usuário
  /// - atributos: Map com atributos do Cognito (name, phone_number, etc)
  ///
  /// Retorna AuthResultado indicando sucesso ou erro.
  Future<AuthResultado> registrarComEmail(
    String email,
    Map<String, String> atributos,
  ) async {
    try {
      // backend ainda não configurou Custom Auth Flow completamente
      // estrutura de atributos pode mudar quando backend definir schema final
      
      Logger.info('[AuthRepository] tentativa de registro — email: $email');

      final atributos_usuario = <AuthUserAttributeKey, String>{};
      
      if (atributos.containsKey('name')) {
        atributos_usuario[AuthUserAttributeKey.name] = atributos['name']!;
      }
      if (atributos.containsKey('phone_number')) {
        atributos_usuario[AuthUserAttributeKey.phoneNumber] =
            atributos['phone_number']!;
      }
      if (atributos.containsKey('birthdate')) {
        atributos_usuario[AuthUserAttributeKey.birthdate] =
            atributos['birthdate']!;
      }
      if (atributos.containsKey('address')) {
        atributos_usuario[AuthUserAttributeKey.address] = atributos['address']!;
      }

      final resultado = await Amplify.Auth.signUp(
        username: email,
        password: '', // Custom Auth não usa senha
        options: SignUpOptions(
          userAttributes: atributos_usuario,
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
          precisa_confirmacao: true,
          user_id: resultado.userId,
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
  /// - Retorna AuthResultado com precisa_confirmacao = true
  /// - Controller deve abrir bottomsheet de OTP
  ///
  /// Parâmetros:
  /// - email: Email do usuário
  ///
  /// Retorna AuthResultado indicando sucesso ou erro.
  Future<AuthResultado> loginComEmail(String email) async {
    try {
      // backend ainda não configurou Custom Auth Flow e Lambda triggers completamente
      // quando configurado, Lambda enviará OTP automaticamente para o email
      
      Logger.info('[AuthRepository] tentativa de login — email: $email');

      // Custom Auth Flow é configurado no backend (Lambda triggers)
      // Não precisa especificar authFlowType aqui
      final resultado = await Amplify.Auth.signIn(
        username: email,
      );

      // verificar qual é o próximo passo do fluxo
      switch (resultado.nextStep.signInStep) {
        case AuthSignInStep.confirmSignInWithCustomChallenge:
          Logger.info(
            '[AuthRepository] login requer OTP — email: $email',
          );
          return AuthResultado.sucesso(precisa_confirmacao: true);

        case AuthSignInStep.done:
          final usuario = await Amplify.Auth.getCurrentUser();
          Logger.info(
            '[AuthRepository] login concluído — userId: ${usuario.userId}',
          );
          return AuthResultado.sucesso(
            user_id: usuario.userId,
            usuario: usuario,
          );

        default:
          Logger.erro(
            '[AuthRepository] fluxo inesperado — step: ${resultado.nextStep.signInStep}',
          );
          return AuthResultado.erro('Fluxo de autenticação inesperado');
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

  /// Confirma código OTP após registro (signUp).
  ///
  /// Usado apenas após registrarComEmail() quando precisa_confirmacao = true.
  /// Confirma o registro mas NÃO autentica o usuário.
  /// Após confirmação, usuário deve fazer login.
  ///
  /// Parâmetros:
  /// - email: Email do usuário
  /// - codigo: Código OTP de 5 dígitos
  ///
  /// Retorna AuthResultado indicando sucesso ou erro.
  Future<AuthResultado> confirmarRegistro(String email, String codigo) async {
    try {
      Logger.info('[AuthRepository] confirmando registro — email: $email');

      final resultado = await Amplify.Auth.confirmSignUp(
        username: email,
        confirmationCode: codigo,
      );

      if (resultado.isSignUpComplete) {
        Logger.info('[AuthRepository] registro confirmado — email: $email');
        return AuthResultado.sucesso();
      } else {
        Logger.aviso('[AuthRepository] registro incompleto — email: $email');
        return AuthResultado.erro('Confirmação incompleta');
      }
    } on AuthException catch (e) {
      final mensagem = ErroTradutor.traduzir(e.message);
      Logger.erro(
        '[AuthRepository] erro ao confirmar registro — email: $email, erro: ${e.message}',
      );
      return AuthResultado.erro(mensagem);
    } catch (e) {
      Logger.erro('[AuthRepository] erro inesperado ao confirmar registro — $e');
      return AuthResultado.erro('Erro ao confirmar código. Tente novamente');
    }
  }

  /// Confirma código OTP após login (signIn).
  ///
  /// Usado apenas após loginComEmail() quando precisa_confirmacao = true.
  /// Confirma o login e autentica o usuário.
  ///
  /// Parâmetros:
  /// - codigo: Código OTP de 5 dígitos
  ///
  /// Retorna AuthResultado indicando sucesso ou erro.
  Future<AuthResultado> confirmarLogin(String codigo) async {
    try {
      Logger.info('[AuthRepository] confirmando login');

      final resultado = await Amplify.Auth.confirmSignIn(
        confirmationValue: codigo,
      );

      if (resultado.isSignedIn) {
        final usuario = await Amplify.Auth.getCurrentUser();
        Logger.info(
          '[AuthRepository] login confirmado — userId: ${usuario.userId}',
        );
        return AuthResultado.sucesso(
          user_id: usuario.userId,
          usuario: usuario,
        );
      } else {
        Logger.aviso('[AuthRepository] login incompleto');
        return AuthResultado.erro('Confirmação incompleta');
      }
    } on AuthException catch (e) {
      final mensagem = ErroTradutor.traduzir(e.message);
      Logger.erro(
        '[AuthRepository] erro ao confirmar login — erro: ${e.message}',
      );
      return AuthResultado.erro(mensagem);
    } catch (e) {
      Logger.erro('[AuthRepository] erro inesperado ao confirmar login — $e');
      return AuthResultado.erro('Erro ao confirmar código. Tente novamente');
    }
  }

  /// Login com Google.
  ///
  /// Backend ainda não configurou provider Google no Cognito.
  /// Requer configuração de OAuth Client ID no console AWS.
  Future<AuthResultado> loginComGoogle() async {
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
  Future<AuthResultado> loginComApple() async {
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
  Future<AuthResultado> loginComFacebook() async {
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
  Future<bool> estaAutenticado() async {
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
  Future<AuthUser?> obterUsuarioAtual() async {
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
