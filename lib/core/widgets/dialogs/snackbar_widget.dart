import '../../helpers/snackbar_service.dart';

/// Snackbar padronizado do aplicativo.
///
/// Fornece métodos estáticos para diferentes tipos de snackbars:
/// - success: Snackbar de sucesso (verde)
/// - error: Snackbar de erro (vermelho)
/// - info: Snackbar informativo (azul)
/// - warning: Snackbar de aviso (laranja)
///
/// Exemplo:
/// ```dart
/// AbelySnackbar.success('Operação realizada com sucesso');
/// AbelySnackbar.error('Erro ao processar solicitação');
/// AbelySnackbar.info('Verifique sua conexão');
/// AbelySnackbar.warning('Atenção: dados incompletos');
/// ```
class AbelySnackbar {
  /// Exibe snackbar de sucesso.
  ///
  /// Usa esquema de cores verde para indicar sucesso.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void success(String message, {Duration? duration}) {
    SnackbarService.success(message, duration: duration);
  }

  /// Exibe snackbar de erro.
  ///
  /// Usa esquema de cores vermelho para indicar erro.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void error(String message, {Duration? duration}) {
    SnackbarService.error(message, duration: duration);
  }

  /// Exibe snackbar informativo.
  ///
  /// Usa esquema de cores azul para indicar informação.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void info(String message, {Duration? duration}) {
    SnackbarService.info(message, duration: duration);
  }

  /// Exibe snackbar de aviso.
  ///
  /// Usa esquema de cores laranja para indicar aviso.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void warning(String message, {Duration? duration}) {
    SnackbarService.warning(message, duration: duration);
  }
}
