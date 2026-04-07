import 'package:amplify_flutter/amplify_flutter.dart';

/// Resultado padronizado das operações de autenticação.
///
/// Encapsula o resultado de operações do AuthRepository,
/// facilitando o tratamento no controller.
class AuthResultado {
  /// Indica se a operação foi bem-sucedida
  final bool sucesso;

  /// Mensagem de erro em português (null se sucesso)
  final String? mensagemErro;

  /// Indica se a operação requer confirmação adicional (ex: OTP)
  final bool precisaConfirmacao;

  /// ID do usuário (quando disponível)
  final String? userId;

  /// Objeto do usuário autenticado (quando disponível)
  final AuthUser? usuario;

  const AuthResultado({
    required this.sucesso,
    this.mensagemErro,
    this.precisaConfirmacao = false,
    this.userId,
    this.usuario,
  });

  /// Factory para resultado de sucesso
  factory AuthResultado.sucesso({
    bool precisaConfirmacao = false,
    String? userId,
    AuthUser? usuario,
  }) {
    return AuthResultado(
      sucesso: true,
      precisaConfirmacao: precisaConfirmacao,
      userId: userId,
      usuario: usuario,
    );
  }

  /// Factory para resultado de erro
  factory AuthResultado.erro(String mensagem) {
    return AuthResultado(sucesso: false, mensagemErro: mensagem);
  }
}

/// Tradutor de erros do AWS Amplify para mensagens em português.
///
/// Converte códigos de erro técnicos do Amplify em mensagens
/// amigáveis para o usuário final.
class ErroTradutor {
  /// Traduz código de erro do Amplify para mensagem em português
  static String traduzir(String codigoErro) {
    final erros = {
      // Erros de usuário
      'UserNotFoundException': 'Usuário não encontrado',
      'UsernameExistsException': 'Este email já está cadastrado',
      'UserNotConfirmedException': 'Usuário não confirmado',
      'UserLambdaValidationException': 'Erro na validação do usuário',

      // Erros de autenticação
      'NotAuthorizedException': 'Email ou código inválido',
      'InvalidPasswordException': 'Senha inválida',
      'InvalidParameterException': 'Dados inválidos',

      // Erros de código OTP
      'CodeMismatchException': 'Código inválido',
      'ExpiredCodeException': 'Código expirado. Solicite um novo código',
      'CodeDeliveryFailureException': 'Falha ao enviar código',
      'TooManyRequestsException': 'Muitas tentativas. Aguarde alguns minutos',
      'TooManyFailedAttemptsException':
          'Muitas tentativas falhas. Tente novamente mais tarde',

      // Erros de limite
      'LimitExceededException': 'Limite de tentativas excedido',

      // Erros de rede
      'NetworkException': 'Erro de conexão. Verifique sua internet',
      'TimeoutException': 'Tempo esgotado. Tente novamente',

      // Erros de configuração
      'ResourceNotFoundException': 'Recurso não encontrado',
      'InvalidUserPoolConfigurationException':
          'Erro de configuração do sistema',

      // Erros de sessão
      'SessionExpiredException': 'Sessão expirada. Faça login novamente',
      'SignedOutException': 'Você foi desconectado',
    };

    return erros[codigoErro] ?? 'Erro ao autenticar. Tente novamente';
  }
}
