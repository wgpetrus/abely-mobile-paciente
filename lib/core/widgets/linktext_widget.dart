import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Texto clicável com estilo de link (primary + sublinhado).
///
/// Usado para textos como "Esqueceu a senha?", "Criar conta", etc.
///
/// Exemplo:
/// ```dart
/// AbelyLinkText(
///   text: 'Esqueceu a senha?',
///   onTap: () => Get.to(() => const PasswordRecoveryView()),
/// )
/// ```
class AbelyLinkText extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final TextStyle? style;

  const AbelyLinkText({
    super.key,
    required this.text,
    required this.onTap,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        text,
        style: (style ?? Get.textTheme.bodyMedium)?.copyWith(
          color: AppColors.primary,
          decoration: TextDecoration.underline,
          decorationColor: AppColors.primary,
        ),
      ),
    );
  }
}
