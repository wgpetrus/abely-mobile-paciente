import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';

/// Campo de busca padronizado do aplicativo.
///
/// Exemplo:
/// ```dart
/// AbelySearchField(
///   hint: 'Buscar médicos',
///   controller: buscaController,
///   onChanged: (value) => filtrarMedicos(value),
///   onSubmit: (value) => realizarBusca(value),
/// )
/// ```
class AbelySearchField extends StatefulWidget {
  final String? hint;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmit;
  final bool enabled;

  const AbelySearchField({
    super.key,
    this.hint,
    this.controller,
    this.onChanged,
    this.onSubmit,
    this.enabled = true,
  });

  @override
  State<AbelySearchField> createState() => _AbelySearchFieldState();
}

class _AbelySearchFieldState extends State<AbelySearchField> {
  late TextEditingController _controller;
  var _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(_onTextChanged);
    _hasText = _controller.text.isNotEmpty;
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = _controller.text.isNotEmpty;
    if (_hasText != hasText) {
      setState(() {
        _hasText = hasText;
      });
    }
  }

  void _clearText() {
    _controller.clear();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmit,
      enabled: widget.enabled,
      style: Get.textTheme.bodyLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: Get.isDarkMode 
            ? AppColors.neutralWhite 
            : AppColors.neutralNormal,
      ),
      decoration: InputDecoration(
        hintText: widget.hint ?? 'Buscar...',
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
        prefixIcon: const Icon(FluentIcons.search_24_regular, size: 20),
        suffixIcon: _hasText
            ? IconButton(
                icon: const Icon(FluentIcons.dismiss_24_regular, size: 20),
                onPressed: widget.enabled ? _clearText : null,
              )
            : null,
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
          vertical: 14,
        ),
      ),
    );
  }
}

/// Alias para compatibilidade com código existente.
@Deprecated('Use AbelySearchField instead')
typedef AbelySearchBar = AbelySearchField;

