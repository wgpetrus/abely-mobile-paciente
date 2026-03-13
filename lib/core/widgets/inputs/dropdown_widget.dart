import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
      value: value,
      items: items,
      onChanged: onChanged,
      validator: validator,
      style: Get.textTheme.bodyLarge,
      decoration: InputDecoration(
        labelText: isRequired && label != null ? '$label *' : label,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.outline,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.primary,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.error,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Get.theme.colorScheme.error,
            width: 2,
          ),
        ),
        filled: true,
        fillColor: Get.theme.colorScheme.surface,
      ),
      dropdownColor: Get.theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(12),
    );
  }
}
