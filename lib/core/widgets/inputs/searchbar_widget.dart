import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Barra de busca padronizada do aplicativo.
///
/// Exemplo:
/// ```dart
/// AbelySearchBar(
///   hint: 'Buscar médicos',
///   controller: buscaController,
///   onChanged: (value) => filtrarMedicos(value),
///   onSubmit: (value) => realizarBusca(value),
/// )
/// ```
class AbelySearchBar extends StatelessWidget {
  final String? hint;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmit;

  const AbelySearchBar({
    super.key,
    this.hint,
    this.controller,
    this.onChanged,
    this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      onSubmitted: onSubmit,
      style: Get.textTheme.bodyLarge,
      decoration: InputDecoration(
        hintText: hint ?? 'Buscar',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: controller?.text.isNotEmpty ?? false
            ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  controller?.clear();
                  onChanged?.call('');
                },
              )
            : null,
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
        filled: true,
        fillColor: Get.theme.colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
    );
  }
}
