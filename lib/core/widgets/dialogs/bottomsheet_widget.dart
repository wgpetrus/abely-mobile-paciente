import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';
import 'package:abely/app_theme.dart';

/// Bottom sheet padronizado usando Wolt Modal Sheet.
///
/// Todas as variações usam Wolt Modal Sheet para melhor UX e animações.
///
/// Variações disponíveis:
/// - simple: Sheet simples com conteúdo customizado
/// - list: Sheet com lista de itens
/// - form: Sheet com formulário
/// - multiPage: Sheet com múltiplas páginas
///
/// Exemplo:
/// ```dart
/// await AbelyBottomSheet.simple(
///   context: context,
///   title: 'Opções',
///   child: YourContent(),
/// );
/// ```
class AbelyBottomSheet {
  /// Variação para bottom sheet simples.
  ///
  /// Exibe conteúdo customizado com título opcional e header padronizado.
  static Future<T?> simple<T>({
    required BuildContext context,
    String? title,
    required Widget child,
    bool isDismissible = true,
    double? height,
  }) {
    return WoltModalSheet.show<T>(
      context: context,
      pageListBuilder: (context) => [
        _buildSimplePage(
          context: context,
          title: title,
          child: child,
          height: height,
        ),
      ],
      modalTypeBuilder: (context) => WoltModalType.bottomSheet(),
      barrierDismissible: isDismissible,
      enableDrag: isDismissible,
    );
  }

  /// Variação para bottom sheet com lista.
  ///
  /// Exibe lista de itens clicáveis com separadores.
  static Future<T?> list<T>({
    required BuildContext context,
    String? title,
    required List<Widget> items,
    bool isDismissible = true,
  }) {
    return WoltModalSheet.show<T>(
      context: context,
      pageListBuilder: (context) => [
        _buildListPage(
          context: context,
          title: title,
          items: items,
        ),
      ],
      modalTypeBuilder: (context) => WoltModalType.bottomSheet(),
      barrierDismissible: isDismissible,
      enableDrag: isDismissible,
    );
  }

  /// Variação para bottom sheet com formulário.
  ///
  /// Exibe formulário com padding adequado e scroll automático.
  static Future<T?> form<T>({
    required BuildContext context,
    String? title,
    required Widget form,
    bool isDismissible = true,
  }) {
    return WoltModalSheet.show<T>(
      context: context,
      pageListBuilder: (context) => [
        _buildFormPage(
          context: context,
          title: title,
          form: form,
        ),
      ],
      modalTypeBuilder: (context) => WoltModalType.bottomSheet(),
      barrierDismissible: isDismissible,
      enableDrag: isDismissible,
    );
  }

  /// Variação para bottom sheet com múltiplas páginas.
  ///
  /// Usa navegação entre páginas do Wolt Modal Sheet.
  static Future<T?> multiPage<T>({
    required BuildContext context,
    required List<WoltModalSheetPage> pages,
    bool isDismissible = true,
  }) {
    return WoltModalSheet.show<T>(
      context: context,
      pageListBuilder: (context) => pages,
      modalTypeBuilder: (context) => WoltModalType.bottomSheet(),
      barrierDismissible: isDismissible,
      enableDrag: isDismissible,
    );
  }

  /// Constrói página simples do Wolt Modal Sheet.
  static WoltModalSheetPage _buildSimplePage({
    required BuildContext context,
    String? title,
    required Widget child,
    double? height,
  }) {
    return WoltModalSheetPage(
      hasSabGradient: false,
      backgroundColor: Get.theme.scaffoldBackgroundColor,
      topBarTitle: title != null
          ? Text(
              title,
              style: Get.textTheme.titleLarge?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            )
          : null,
      isTopBarLayerAlwaysVisible: title != null,
      trailingNavBarWidget: title != null
          ? IconButton(
              icon: const Icon(Icons.close_rounded, size: 24),
              onPressed: () => Navigator.of(context).pop(),
              padding: const EdgeInsets.all(AppSpacing.sm),
            )
          : null,
      child: Container(
        height: height,
        padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.xxl / 1.5),
        child: child,
      ),
    );
  }

  /// Constrói página de lista do Wolt Modal Sheet.
  static WoltModalSheetPage _buildListPage({
    required BuildContext context,
    String? title,
    required List<Widget> items,
  }) {
    return WoltModalSheetPage(
      hasSabGradient: false,
      backgroundColor: Get.theme.scaffoldBackgroundColor,
      topBarTitle: title != null
          ? Text(
              title,
              style: Get.textTheme.titleLarge?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            )
          : null,
      isTopBarLayerAlwaysVisible: title != null,
      trailingNavBarWidget: title != null
          ? IconButton(
              icon: const Icon(Icons.close_rounded, size: 24),
              onPressed: () => Navigator.of(context).pop(),
              padding: const EdgeInsets.all(AppSpacing.sm),
            )
          : null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.xxl / 1.5),
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          separatorBuilder: (context, index) => Divider(
            height: 1,
            color: Get.theme.colorScheme.outline.withValues(alpha: 0.2),
          ),
          itemBuilder: (context, index) => items[index],
        ),
      ),
    );
  }

  /// Constrói página de formulário do Wolt Modal Sheet.
  static WoltModalSheetPage _buildFormPage({
    required BuildContext context,
    String? title,
    required Widget form,
  }) {
    return WoltModalSheetPage(
      hasSabGradient: false,
      backgroundColor: Get.theme.scaffoldBackgroundColor,
      topBarTitle: title != null
          ? Text(
              title,
              style: Get.textTheme.titleLarge?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            )
          : null,
      isTopBarLayerAlwaysVisible: title != null,
      trailingNavBarWidget: title != null
          ? IconButton(
              icon: const Icon(Icons.close_rounded, size: 24),
              onPressed: () => Navigator.of(context).pop(),
              padding: const EdgeInsets.all(AppSpacing.sm),
            )
          : null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.xxl / 1.5),
        child: SingleChildScrollView(
          child: form,
        ),
      ),
    );
  }
}
