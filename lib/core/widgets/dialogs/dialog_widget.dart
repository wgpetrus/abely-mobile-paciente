import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Dialog padronizado do aplicativo conforme Design System.
///
/// Estrutura visual:
/// - Fundo adaptável ao tema (claro/escuro)
/// - Botão X no canto superior direito
/// - Título em negrito
/// - Mensagem com suporte a link "Read more" opcional
/// - Botões de ação na parte inferior
///
/// Variações:
/// - confirm: Dialog de confirmação com 2 botões (Back + Next/Confirmar)
/// - alert: Dialog de alerta com 1 botão (OK)
/// - success: Dialog de sucesso com ícone
/// - error: Dialog de erro com ícone
/// - info: Dialog informativo com link "Read more"
///
/// Exemplo:
/// ```dart
/// await AbelyDialog.show(
///   context,
///   AbelyDialog.confirm(
///     title: 'Confirmação',
///     message: 'Deseja realmente sair?',
///     onConfirm: () => sair(),
///   ),
/// );
/// ```
class AbelyDialog extends StatelessWidget {
  final String? title;
  final String message;
  final String? confirmText;
  final String? cancelText;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final Color? titleColor;
  final IconData? icon;
  final Color? iconColor;
  final String? linkText;
  final VoidCallback? onLinkTap;

  const AbelyDialog({
    super.key,
    this.title,
    required this.message,
    this.confirmText,
    this.cancelText,
    this.onConfirm,
    this.onCancel,
    this.titleColor,
    this.icon,
    this.iconColor,
    this.linkText,
    this.onLinkTap,
  });

  /// Variação para dialog de confirmação.
  ///
  /// Exibe botões "Voltar" (cancelar) e "Próximo" (confirmar).
  /// Baseado no design padrão do sistema.
  factory AbelyDialog.confirm({
    String? title,
    required String message,
    String? confirmText,
    String? cancelText,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    return AbelyDialog(
      title: title ?? 'Confirmação',
      message: message,
      confirmText: confirmText ?? 'Próximo',
      cancelText: cancelText ?? 'Voltar',
      onConfirm: onConfirm,
      onCancel: onCancel,
    );
  }

  /// Variação para dialog de alerta.
  ///
  /// Exibe apenas botão de fechar (OK).
  factory AbelyDialog.alert({
    String? title,
    required String message,
    String? confirmText,
  }) {
    return AbelyDialog(
      title: title ?? 'Atenção',
      message: message,
      confirmText: confirmText ?? 'OK',
      icon: FluentIcons.info_24_regular,
      iconColor: AppColors.warning,
    );
  }

  /// Variação para dialog de sucesso.
  ///
  /// Exibe ícone de sucesso e botão de fechar.
  factory AbelyDialog.success({
    String? title,
    required String message,
    String? confirmText,
  }) {
    return AbelyDialog(
      title: title ?? 'Sucesso',
      message: message,
      confirmText: confirmText ?? 'OK',
      icon: FluentIcons.checkmark_circle_24_regular,
      iconColor: AppColors.success,
      titleColor: AppColors.success,
    );
  }

  /// Variação para dialog de erro.
  ///
  /// Exibe ícone de erro e botão de fechar.
  factory AbelyDialog.error({
    String? title,
    required String message,
    String? confirmText,
  }) {
    return AbelyDialog(
      title: title ?? 'Erro',
      message: message,
      confirmText: confirmText ?? 'OK',
      icon: FluentIcons.error_circle_24_regular,
      iconColor: AppColors.error,
      titleColor: AppColors.error,
    );
  }

  /// Variação para dialog informativo com link "Saiba mais".
  ///
  /// Baseado no design de referência com link sublinhado.
  factory AbelyDialog.info({
    required String title,
    required String message,
    String? linkText,
    VoidCallback? onLinkTap,
    String? confirmText,
    String? cancelText,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    return AbelyDialog(
      title: title,
      message: message,
      linkText: linkText ?? 'Saiba mais',
      onLinkTap: onLinkTap,
      confirmText: confirmText ?? 'Próximo',
      cancelText: cancelText ?? 'Voltar',
      onConfirm: onConfirm,
      onCancel: onCancel,
    );
  }

  /// Exibe o dialog.
  ///
  /// Retorna true se confirmado, false se cancelado, null se fechado.
  static Future<bool?> show(BuildContext context, AbelyDialog dialog) {
    return showDialog<bool>(
      context: context,
      builder: (context) => dialog,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.medium),
      ),
      backgroundColor: Get.isDarkMode ? AppColors.surfaceDark : Colors.white,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header com título e botão X
            Row(
              children: [
                Expanded(
                  child: icon != null
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(AppSpacing.sm),
                              decoration: BoxDecoration(
                                color: (iconColor ?? AppColors.primary)
                                    .withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                icon,
                                size: 24,
                                color: iconColor ?? AppColors.primary,
                              ),
                            ),
                            if (title != null) ...[
                              AbelySpacer.small(),
                              Text(
                                title!,
                                style: Get.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: titleColor,
                                ),
                              ),
                            ],
                          ],
                        )
                      : title != null
                          ? Text(
                              title!,
                              style: Get.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: titleColor,
                              ),
                            )
                          : const SizedBox.shrink(),
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Icon(
                    FluentIcons.dismiss_24_regular,
                    color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.5),
                    size: 20,
                  ),
                ),
              ],
            ),

            AbelySpacer.medium(),

            // Mensagem
            RichText(
              text: TextSpan(
                style: Get.textTheme.bodyMedium,
                children: [
                  TextSpan(text: message),
                  if (linkText != null) ...[
                    const TextSpan(text: ' '),
                    WidgetSpan(
                      child: GestureDetector(
                        onTap: onLinkTap,
                        child: Text(
                          linkText!,
                          style: Get.textTheme.bodyMedium?.copyWith(
                            color: AppColors.primary,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            AbelySpacer.large(),

            // Botões de ação
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (cancelText != null) ...[
                  GestureDetector(
                    onTap: () {
                      if (onCancel != null) onCancel!();
                      Navigator.of(context).pop(false);
                    },
                    child: Text(
                      cancelText!,
                      style: Get.textTheme.bodyLarge?.copyWith(
                        color: Get.theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                  AbelySpacer.horizontalLarge(),
                ],
                if (confirmText != null)
                  GestureDetector(
                    onTap: () {
                      if (onConfirm != null) onConfirm!();
                      Navigator.of(context).pop(true);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: iconColor ?? AppColors.primary,
                        borderRadius: BorderRadius.circular(AppRadius.small),
                      ),
                      child: Text(
                        confirmText!,
                        style: Get.textTheme.bodyLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
