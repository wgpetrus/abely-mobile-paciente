import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Barra de navegação superior padronizada do aplicativo.
///
/// Variações disponíveis:
/// - [AbelyAppBar.simple]: AppBar básica com título
/// - [AbelyAppBar.withSearch]: AppBar com campo de busca
/// - [AbelyAppBar.withActions]: AppBar com botões de ação
///
/// Exemplo de uso:
/// ```dart
/// AbelyAppBar.simple(
///   title: 'Meu Perfil',
///   showBackButton: true,
/// )
///
/// AbelyAppBar.withActions(
///   title: 'Configurações',
///   actions: [
///     IconButton(icon: Icon(Icons.save), onPressed: () {}),
///   ],
/// )
/// ```
class AbelyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showBackButton;
  final List<Widget>? actions;
  final VoidCallback? onBack;
  final Widget? searchField;

  const AbelyAppBar({
    super.key,
    this.title,
    this.showBackButton = true,
    this.actions,
    this.onBack,
    this.searchField,
  });

  /// AppBar básica com título.
  factory AbelyAppBar.simple({
    String? title,
    bool showBackButton = true,
    VoidCallback? onBack,
  }) {
    return AbelyAppBar(
      title: title,
      showBackButton: showBackButton,
      onBack: onBack,
    );
  }

  /// AppBar com campo de busca.
  factory AbelyAppBar.withSearch({
    String? title,
    Widget? searchField,
    bool showBackButton = true,
  }) {
    return AbelyAppBar(
      title: title,
      showBackButton: showBackButton,
      searchField: searchField,
    );
  }

  /// AppBar com botões de ação.
  factory AbelyAppBar.withActions({
    String? title,
    required List<Widget> actions,
    bool showBackButton = true,
    VoidCallback? onBack,
  }) {
    return AbelyAppBar(
      title: title,
      showBackButton: showBackButton,
      actions: actions,
      onBack: onBack,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: searchField ?? (title != null ? Text(title!) : null),
      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: onBack ?? () => Get.back(),
            )
          : null,
      actions: actions != null
          ? [
              ...actions!,
              const SizedBox(width: 12),
            ]
          : null,
      leadingWidth: showBackButton ? 56 : null,
      titleSpacing: showBackButton ? 0 : 12,
      backgroundColor: Get.theme.colorScheme.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: Get.textTheme.headlineMedium?.copyWith(
        color: Colors.white,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
