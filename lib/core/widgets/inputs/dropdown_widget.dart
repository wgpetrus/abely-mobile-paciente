import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Dropdown padronizado do aplicativo.
///
/// Exemplo:
/// ```dart
/// AbelyDropdown<String>(
///   label: 'Gênero',
///   items: [
///     DropdownMenuItem(value: 'M', child: Text('Masculino')),
///     DropdownMenuItem(value: 'F', child: Text('Feminino')),
///   ],
///   value: generoSelecionado,
///   onChanged: (value) => setState(() => generoSelecionado = value),
/// )
/// ```
class AbelyDropdown<T> extends StatelessWidget {
  final String? label;
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final void Function(T?)? onChanged;
  final String? Function(T?)? validator;
  final String? hint;
  final bool isRequired;

  const AbelyDropdown({
    super.key,
    this.label,
    required this.items,
    this.value,
    this.onChanged,
    this.validator,
    this.hint,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      items: items,
      onChanged: onChanged,
      validator: validator,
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
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(
            color: AppColors.primary50,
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
      dropdownColor: Get.theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(AppRadius.medium),
      icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 24),
    );
  }
}



