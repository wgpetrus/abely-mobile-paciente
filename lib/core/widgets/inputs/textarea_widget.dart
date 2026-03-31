import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Campo de texto multi-linha padronizado.
///
/// Baseado no AbelyTextField, mas otimizado para textos longos.
///
/// Exemplo:
/// ```dart
/// AbelyTextArea(
///   label: 'Observações',
///   controller: observacoesController,
///   helperText: 'Descreva detalhes importantes',
///   maxLines: 5,
/// )
/// ```
class AbelyTextArea extends StatelessWidget {
  final String? label;
  final String? hint;
  final String? helperText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool isRequired;
  final int maxLines;
  final bool enabled;

  const AbelyTextArea({
    super.key,
    this.label,
    this.hint,
    this.helperText,
    this.controller,
    this.validator,
    this.onChanged,
    this.isRequired = false,
    this.maxLines = 4,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      maxLines: maxLines,
      enabled: enabled,
      keyboardType: TextInputType.multiline,
      style: Get.textTheme.bodyLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: Get.isDarkMode 
            ? AppColors.neutralWhite 
            : AppColors.neutralNormal,
      ),
      decoration: InputDecoration(
        labelText: isRequired && label != null ? '$label *' : label,
        hintText: hint,
        hintStyle: Get.textTheme.bodyLarge?.copyWith(
          fontSize: 15,
          fontWeight: FontWeight.w300,
          color: Get.isDarkMode 
              ? AppColors.neutralSubdued 
              : AppColors.neutralMuted,
        ),
        labelStyle: Get.textTheme.bodyLarge?.copyWith(
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: Get.isDarkMode 
              ? AppColors.neutralSubdued 
              : AppColors.neutralMuted,
        ),
        helperText: helperText,
        alignLabelWithHint: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: AppColors.primary50,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: AppColors.primary,
            width: 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.error,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.error,
            width: 1,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        filled: true,
        fillColor: enabled
            ? Get.theme.colorScheme.surface
            : Get.theme.colorScheme.surface.withValues(alpha: 0.5),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }
}



