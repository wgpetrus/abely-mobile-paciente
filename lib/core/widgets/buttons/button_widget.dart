import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Botão padronizado do aplicativo.
///
/// Variações:
/// - AbelyButton.primary(): Botão preenchido primário
/// - AbelyButton.secondary(): Botão com borda secundário
/// - AbelyButton.text(): Botão apenas texto
/// - AbelyButton.icon(): Botão com ícone e texto
///
/// Exemplo:
/// ```dart
/// AbelyButton.primary(
///   text: 'Salvar',
///   onPressed: () => controller.salvar(),
/// )
/// ```
class AbelyButton extends StatelessWidget {
  final String? text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final bool fullWidth;
  final ButtonStyle? style;

  const AbelyButton({
    super.key,
    this.text,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.fullWidth = false,
    this.style,
  });

  /// Variação para botão primário preenchido.
  factory AbelyButton.primary({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    bool fullWidth = false,
  }) {
    return AbelyButton(
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      fullWidth: fullWidth,
      style: FilledButton.styleFrom(
        backgroundColor: Get.theme.colorScheme.primary,
        foregroundColor: Get.theme.colorScheme.onPrimary,
        disabledBackgroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.12),
        disabledForegroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.38),
        minimumSize: const Size(0, 52),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
      ),
    );
  }

  /// Variação para botão secundário com borda.
  factory AbelyButton.secondary({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    bool fullWidth = false,
  }) {
    return AbelyButton(
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      fullWidth: fullWidth,
      style: OutlinedButton.styleFrom(
        foregroundColor: Get.theme.colorScheme.primary,
        disabledForegroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.38),
        minimumSize: const Size(0, 52),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        side: BorderSide(
          color: Get.theme.colorScheme.primary,
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
      ),
    );
  }

  /// Variação para botão apenas texto.
  factory AbelyButton.text({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    bool fullWidth = false,
  }) {
    return AbelyButton(
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      fullWidth: fullWidth,
      style: TextButton.styleFrom(
        foregroundColor: Get.theme.colorScheme.primary,
        disabledForegroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.38),
        minimumSize: const Size(0, 52),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
      ),
    );
  }

  /// Variação para botão com ícone e texto.
  factory AbelyButton.icon({
    required String text,
    required IconData icon,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    bool fullWidth = false,
  }) {
    return AbelyButton(
      text: text,
      icon: icon,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      fullWidth: fullWidth,
      style: FilledButton.styleFrom(
        backgroundColor: Get.theme.colorScheme.primary,
        foregroundColor: Get.theme.colorScheme.onPrimary,
        disabledBackgroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.12),
        disabledForegroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.38),
        minimumSize: const Size(0, 52),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isButtonDisabled = isDisabled || isLoading || onPressed == null;

    Widget buttonChild;
    if (isLoading) {
      buttonChild = SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          valueColor: AlwaysStoppedAnimation<Color>(
            style?.foregroundColor?.resolve({}) ?? Get.theme.colorScheme.onPrimary,
          ),
        ),
      );
    } else if (icon != null && text != null) {
      buttonChild = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20),
          SizedBox(width: AppSpacing.sm),
          Text(
            text!,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ],
      );
    } else {
      buttonChild = Text(
        text ?? '',
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      );
    }

    final button = _buildButton(buttonChild, isButtonDisabled);

    if (fullWidth) {
      return SizedBox(
        width: double.infinity,
        child: button,
      );
    }

    return button;
  }

  Widget _buildButton(Widget child, bool isButtonDisabled) {
    if (style?.backgroundColor != null) {
      return FilledButton(
        onPressed: isButtonDisabled ? null : onPressed,
        style: style,
        child: child,
      );
    } else if (style?.side != null) {
      return OutlinedButton(
        onPressed: isButtonDisabled ? null : onPressed,
        style: style,
        child: child,
      );
    } else {
      return TextButton(
        onPressed: isButtonDisabled ? null : onPressed,
        style: style,
        child: child,
      );
    }
  }
}
