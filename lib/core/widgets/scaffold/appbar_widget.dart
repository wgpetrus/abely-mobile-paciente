import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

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
  final Widget? leading;

  const AbelyAppBar({
    super.key,
    this.title,
    this.showBackButton = true,
    this.actions,
    this.onBack,
    this.searchField,
    this.leading,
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
    Widget? leading,
  }) {
    return AbelyAppBar(
      title: title,
      showBackButton: showBackButton,
      actions: actions,
      onBack: onBack,
      leading: leading,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: searchField ?? (title != null ? Text(title!) : null),
      leading: leading ?? (showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back_rounded, size: 24),
              onPressed: onBack ?? () => Get.back(),
            )
          : null),
      actions: actions != null
          ? [
              ...actions!,
              AbelySpacer.horizontalSmall(),
            ]
          : null,
      leadingWidth: (leading != null || showBackButton) ? 56 : null,
      titleSpacing: (leading != null || showBackButton) ? 0 : 16,
      backgroundColor: Get.theme.colorScheme.primary,
      foregroundColor: Get.theme.colorScheme.onPrimary,
      elevation: 2,
      shadowColor: Get.theme.colorScheme.shadow.withValues(alpha: 0.15),
      centerTitle: true,
      titleTextStyle: Get.textTheme.headlineMedium?.copyWith(
        color: Get.theme.colorScheme.onPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
