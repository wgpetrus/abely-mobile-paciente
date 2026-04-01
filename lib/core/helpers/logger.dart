import 'package:flutter/foundation.dart';

/// Serviço centralizado para logs do aplicativo.
///
/// Fornece métodos estáticos para registrar erros, avisos e informações
/// seguindo o formato padronizado: [ClassName] ação — contexto
///
/// Os logs são controlados por flag de ambiente e só aparecem em modo debug.
///
/// Exemplo:
/// ```dart
/// Logger.erro('[PerfilRepository] falha ao salvar perfil — ${e.toString()}');
/// Logger.aviso('[PerfilRepository] campo "telefone" ausente, usando vazio como fallback');
/// Logger.info('[AuthRepository] usuário autenticado — $uid');
/// ```
class Logger {
  /// Flag que controla se os logs devem ser exibidos.
  ///
  /// Por padrão, logs só aparecem em modo debug.
  static bool _enabled = kDebugMode;

  /// Define se os logs devem ser exibidos.
  static void set_enabled(bool enabled) {
    _enabled = enabled;
  }

  /// Registra mensagem de erro.
  ///
  /// Usar quando algo quebrou e o fluxo não pode continuar normalmente.
  ///
  /// Formato obrigatório: [NomeClasse] ação realizada ou falha — contexto relevante
  ///
  /// Exemplo:
  /// ```dart
  /// Logger.erro('[PerfilRepository] erro ao carregar perfil — ${e.toString()}');
  /// ```
  static void erro(String message) {
    if (_enabled) {
      debugPrint('ERRO: $message');
    }
  }

  /// Registra mensagem de aviso.
  ///
  /// Usar quando algo inesperado aconteceu mas o fluxo continuou com fallback.
  ///
  /// Formato obrigatório: [NomeClasse] ação realizada ou falha — contexto relevante
  ///
  /// Exemplo:
  /// ```dart
  /// Logger.aviso('[PerfilRepository] campo "telefone" ausente, usando vazio como fallback');
  /// ```
  static void aviso(String message) {
    if (_enabled) {
      debugPrint('AVISO: $message');
    }
  }

  /// Registra mensagem informativa.
  ///
  /// Usar para eventos relevantes de negócio para rastreabilidade em produção.
  /// Usar com moderação.
  ///
  /// Formato obrigatório: [NomeClasse] ação realizada ou falha — contexto relevante
  ///
  /// Exemplo:
  /// ```dart
  /// Logger.info('[AuthRepository] usuário autenticado — $uid');
  /// ```
  static void info(String message) {
    if (_enabled) {
      debugPrint('INFO: $message');
    }
  }
}
