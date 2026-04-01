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
    return AuthResultado(
      sucesso: false,
      mensagemErro: mensagem,
    );
  }
}
