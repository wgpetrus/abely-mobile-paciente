import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/core/helpers/default_formatters.dart';
import 'package:abely/app_theme.dart';

/// Campo de texto padronizado do aplicativo.
///
/// Variações:
/// - AbelyTextField.email(): Campo para email
/// - AbelyTextField.password(): Campo para senha
/// - AbelyTextField.phone(): Campo para telefone com máscara (##) #####-####
/// - AbelyTextField.cpf(): Campo para CPF com máscara ###.###.###-##
/// - AbelyTextField.cep(): Campo para CEP com máscara #####-###
/// - AbelyTextField.date(): Campo para data com máscara ##/##/####
///
/// Exemplo:
/// ```dart
/// AbelyTextField(
///   label: 'Nome',
///   controller: nomeController,
///   helperText: 'Digite seu nome completo',
///   validator: (value) => value?.isEmpty ?? true ? 'Campo obrigatório' : null,
/// )
///
/// AbelyTextField.email(
///   label: 'Email',
///   controller: emailController,
/// )
/// ```
class AbelyTextField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? helperText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool isRequired;
  final int? maxLines;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool obscureText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool enabled;

  const AbelyTextField({
    super.key,
    this.label,
    this.hint,
    this.helperText,
    this.controller,
    this.validator,
    this.onChanged,
    this.isRequired = false,
    this.maxLines = 1,
    this.keyboardType,
    this.inputFormatters,
    this.obscureText = false,
    this.suffixIcon,
    this.prefixIcon,
    this.enabled = true,
  });

  /// Variação para campo de email.
  factory AbelyTextField.email({
    String? label,
    String? hint,
    String? helperText,
    TextEditingController? controller,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
    bool enabled = true,
  }) {
    return AbelyTextField(
      label: label ?? 'Email',
      hint: hint,
      helperText: helperText,
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      enabled: enabled,
      keyboardType: TextInputType.emailAddress,
      prefixIcon: const Icon(FluentIcons.mail_24_regular, size: 20),
    );
  }

  /// Variação para campo de senha.
  factory AbelyTextField.password({
    String? label,
    String? hint,
    String? helperText,
    TextEditingController? controller,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
    bool enabled,
  }) = _AbelyPasswordFieldWrapper;

  /// Variação para campo de telefone com máscara (##) #####-####.
  factory AbelyTextField.phone({
    String? label,
    String? hint,
    String? helperText,
    TextEditingController? controller,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
    bool enabled = true,
  }) {
    return AbelyTextField(
      label: label ?? 'Telefone',
      hint: hint,
      helperText: helperText,
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      enabled: enabled,
      keyboardType: TextInputType.phone,
      inputFormatters: [DefaultFormatters.phone],
      prefixIcon: const Icon(FluentIcons.phone_24_regular, size: 20),
    );
  }

  /// Variação para campo de CPF com máscara ###.###.###-##.
  factory AbelyTextField.cpf({
    String? label,
    String? hint,
    String? helperText,
    TextEditingController? controller,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
    bool enabled = true,
  }) {
    return AbelyTextField(
      label: label ?? 'CPF',
      hint: hint,
      helperText: helperText,
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      enabled: enabled,
      keyboardType: TextInputType.number,
      inputFormatters: [DefaultFormatters.cpf],
      prefixIcon: const Icon(FluentIcons.person_24_regular, size: 20),
    );
  }

  /// Variação para campo de CEP com máscara #####-###.
  factory AbelyTextField.cep({
    String? label,
    String? hint,
    String? helperText,
    TextEditingController? controller,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
    bool enabled = true,
  }) {
    return AbelyTextField(
      label: label ?? 'CEP',
      hint: hint,
      helperText: helperText,
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      enabled: enabled,
      keyboardType: TextInputType.number,
      inputFormatters: [DefaultFormatters.cep],
      prefixIcon: const Icon(FluentIcons.location_24_regular, size: 20),
    );
  }

  /// Variação para campo de data com máscara ##/##/####.
  factory AbelyTextField.date({
    String? label,
    String? hint,
    String? helperText,
    TextEditingController? controller,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
    bool enabled = true,
  }) {
    return AbelyTextField(
      label: label ?? 'Data',
      hint: hint,
      helperText: helperText,
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      enabled: enabled,
      keyboardType: TextInputType.datetime,
      inputFormatters: [DefaultFormatters.date],
      prefixIcon: const Icon(FluentIcons.calendar_24_regular, size: 20),
    );
  }

  @override
  State<AbelyTextField> createState() => _AbelyTextFieldState();
}

class _AbelyTextFieldState extends State<AbelyTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      onChanged: widget.onChanged,
      maxLines: widget.maxLines,
      keyboardType: widget.keyboardType,
      inputFormatters: widget.inputFormatters,
      obscureText: widget.obscureText,
      enabled: widget.enabled,
      style: Get.textTheme.bodyLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: Get.isDarkMode 
            ? AppColors.neutralWhite 
            : AppColors.neutralNormal,
      ),
      decoration: InputDecoration(
        labelText: widget.isRequired && widget.label != null
            ? '${widget.label} *'
            : widget.label,
        hintText: widget.hint,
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
        helperText: widget.helperText,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.outline.withValues(alpha: 0.5),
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
        fillColor: widget.enabled 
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

/// Campo de senha com toggle de visibilidade.
class _AbelyPasswordFieldWrapper extends AbelyTextField {
  _AbelyPasswordFieldWrapper({
    super.label = 'Senha',
    super.hint,
    super.helperText,
    super.controller,
    super.validator,
    super.onChanged,
    super.enabled = true,
  }) : super(
          obscureText: true,
          keyboardType: TextInputType.visiblePassword,
          prefixIcon: const Icon(FluentIcons.lock_closed_24_regular, size: 20),
        );

  @override
  State<AbelyTextField> createState() => _AbelyPasswordFieldWrapperState();
}

class _AbelyPasswordFieldWrapperState extends State<_AbelyPasswordFieldWrapper> {
  var _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      onChanged: widget.onChanged,
      obscureText: _obscureText,
      enabled: widget.enabled,
      keyboardType: TextInputType.visiblePassword,
      style: Get.textTheme.bodyLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: Get.isDarkMode 
            ? AppColors.neutralWhite 
            : AppColors.neutralNormal,
      ),
      decoration: InputDecoration(
        labelText: widget.isRequired && widget.label != null
            ? '${widget.label} *'
            : widget.label,
        hintText: widget.hint,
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
        helperText: widget.helperText,
        prefixIcon: const Icon(FluentIcons.lock_closed_24_regular, size: 20),
        suffixIcon: IconButton(
          icon: Icon(
            _obscureText ? FluentIcons.eye_24_regular : FluentIcons.eye_off_24_regular,
            size: 20,
          ),
          onPressed: widget.enabled ? () {
            setState(() {
              _obscureText = !_obscureText;
            });
          } : null,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.outline.withValues(alpha: 0.5),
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
        fillColor: widget.enabled 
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



