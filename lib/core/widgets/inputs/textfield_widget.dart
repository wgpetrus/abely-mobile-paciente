import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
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

  const AbelyTextField({
    super.key,
    this.label,
    this.hint,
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
  });

  /// Variação para campo de email.
  factory AbelyTextField.email({
    String? label,
    String? hint,
    TextEditingController? controller,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    return AbelyTextField(
      label: label ?? 'Email',
      hint: hint,
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      keyboardType: TextInputType.emailAddress,
      prefixIcon: const Icon(Icons.email_rounded, size: 20),
    );
  }

  /// Variação para campo de senha.
  factory AbelyTextField.password({
    String? label,
    String? hint,
    TextEditingController? controller,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) = _AbelyPasswordFieldWrapper;

  /// Variação para campo de telefone com máscara (##) #####-####.
  factory AbelyTextField.phone({
    String? label,
    String? hint,
    TextEditingController? controller,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    return AbelyTextField(
      label: label ?? 'Telefone',
      hint: hint,
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      keyboardType: TextInputType.phone,
      inputFormatters: [DefaultFormatters.phone],
      prefixIcon: const Icon(Icons.phone_rounded, size: 20),
    );
  }

  /// Variação para campo de CPF com máscara ###.###.###-##.
  factory AbelyTextField.cpf({
    String? label,
    String? hint,
    TextEditingController? controller,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    return AbelyTextField(
      label: label ?? 'CPF',
      hint: hint,
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      keyboardType: TextInputType.number,
      inputFormatters: [DefaultFormatters.cpf],
      prefixIcon: const Icon(Icons.badge_rounded, size: 20),
    );
  }

  /// Variação para campo de CEP com máscara #####-###.
  factory AbelyTextField.cep({
    String? label,
    String? hint,
    TextEditingController? controller,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    return AbelyTextField(
      label: label ?? 'CEP',
      hint: hint,
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      keyboardType: TextInputType.number,
      inputFormatters: [DefaultFormatters.cep],
      prefixIcon: const Icon(Icons.location_on_rounded, size: 20),
    );
  }

  /// Variação para campo de data com máscara ##/##/####.
  factory AbelyTextField.date({
    String? label,
    String? hint,
    TextEditingController? controller,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    return AbelyTextField(
      label: label ?? 'Data',
      hint: hint,
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      keyboardType: TextInputType.datetime,
      inputFormatters: [DefaultFormatters.date],
      prefixIcon: const Icon(Icons.calendar_today_rounded, size: 20),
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
      style: Get.textTheme.bodyLarge?.copyWith(fontSize: 15),
      decoration: InputDecoration(
        labelText: widget.isRequired && widget.label != null
            ? '${widget.label} *'
            : widget.label,
        hintText: widget.hint,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.outline.withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.primary,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.error,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.error,
            width: 2,
          ),
        ),
        filled: true,
        fillColor: Get.theme.colorScheme.surface,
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
    super.controller,
    super.validator,
    super.onChanged,
  }) : super(
          obscureText: true,
          keyboardType: TextInputType.visiblePassword,
          prefixIcon: const Icon(Icons.lock_rounded, size: 20),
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
      keyboardType: TextInputType.visiblePassword,
      style: Get.textTheme.bodyLarge?.copyWith(fontSize: 15),
      decoration: InputDecoration(
        labelText: widget.isRequired && widget.label != null
            ? '${widget.label} *'
            : widget.label,
        hintText: widget.hint,
        prefixIcon: const Icon(Icons.lock_rounded, size: 20),
        suffixIcon: IconButton(
          icon: Icon(
            _obscureText ? Icons.visibility_rounded : Icons.visibility_off_rounded,
            size: 20,
          ),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.outline.withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.primary,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.error,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.error,
            width: 2,
          ),
        ),
        filled: true,
        fillColor: Get.theme.colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }
}

