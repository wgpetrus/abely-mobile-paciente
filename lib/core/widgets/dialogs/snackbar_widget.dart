import '../../helpers/snackbar_service.dart';

/// API pública do Design System para exibição de snackbars e toasts.
///
/// Este widget DELEGA toda a implementação para SnackbarService.
/// Desenvolvedores devem SEMPRE usar AbelySnackbar, nunca SnackbarService diretamente.
///
/// Tipos disponíveis:
/// - success: Toast simples verde (fluttertoast)
/// - info: Toast simples azul (fluttertoast)
/// - warning: Toast simples amarelo (fluttertoast)
/// - error: Snackbar customizado vermelho sem botão (GetX)
/// - errorWithButton: Snackbar customizado vermelho com botão e link (GetX)
///
/// Exemplo:
/// ```dart
/// AbelySnackbar.success('Perfil salvo com sucesso');
/// AbelySnackbar.info('Verifique sua conexão');
/// AbelySnackbar.warning('Atenção: dados incompletos');
/// AbelySnackbar.error('Erro ao processar solicitação');
/// AbelySnackbar.errorWithButton(
///   'Erro ao salvar perfil',
///   buttonText: 'Tentar novamente',
///   onAction: () => salvarPerfil(),
/// );
/// ```
class AbelySnackbar {
  /// Exibe toast de sucesso com cor verde.
  ///
  /// Usa fluttertoast para exibição simples.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void success(String message, {Duration? duration}) {
    SnackbarService.success(message, duration: duration);
  }

  /// Exibe toast informativo com cor azul.
  ///
  /// Usa fluttertoast para exibição simples.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void info(String message, {Duration? duration}) {
    SnackbarService.info(message, duration: duration);
  }

  /// Exibe toast de aviso com cor amarela.
  ///
  /// Usa fluttertoast para exibição simples.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void warning(String message, {Duration? duration}) {
    SnackbarService.warning(message, duration: duration);
  }

  /// Exibe snackbar de erro sem botão.
  ///
  /// Usa GetX rawSnackbar customizado com título "Atenção".
  /// Cor vermelha, aparece na parte inferior da tela.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 4 segundos)
  static void error(String message, {Duration? duration}) {
    SnackbarService.error(message, duration: duration);
  }

  /// Exibe snackbar de erro com botão de ação.
  ///
  /// Usado para avisos de erro que precisam de ação do usuário.
  /// Usa GetX rawSnackbar customizado com título "Atenção".
  /// Inclui link "Saiba mais" e botão de ação customizável.
  /// Cor vermelha, aparece na parte inferior da tela.
  ///
  /// [message] Mensagem a ser exibida
  /// [buttonText] Texto do botão (padrão: 'Ação')
  /// [onAction] Callback executado ao clicar no botão
  /// [duration] Duração da exibição (padrão: 5 segundos)
  ///
  /// Exemplo:
  /// ```dart
  /// AbelySnackbar.errorWithButton(
  ///   'Erro ao salvar perfil',
  ///   buttonText: 'Tentar novamente',
  ///   onAction: () => salvarPerfil(),
  /// );
  /// ```
  static void errorWithButton(
    String message, {
    String buttonText = 'Ação',
    void Function()? onAction,
    Duration? duration,
  }) {
    SnackbarService.errorWithButton(
      message,
      buttonText: buttonText,
      onAction: onAction,
      duration: duration,
    );
  }
}
