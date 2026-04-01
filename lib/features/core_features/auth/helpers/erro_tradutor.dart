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
      'TooManyRequestsException':
          'Muitas tentativas. Aguarde alguns minutos',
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
