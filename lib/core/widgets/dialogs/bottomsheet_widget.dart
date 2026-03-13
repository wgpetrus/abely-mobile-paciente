import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';
import 'package:abely/app_theme.dart';

/// Bottom sheet padronizado do aplicativo.
///
/// Fornece variações para diferentes tipos de bottom sheets:
/// - simple: Sheet simples com conteúdo customizado
/// - list: Sheet com lista de itens
/// - form: Sheet com formulário
/// - multiPage: Sheet com múltiplas páginas usando wolt_modal_sheet
///
/// Exemplo:
/// ```dart
/// await AbelyBottomSheet.show(
///   context,
///   AbelyBottomSheet.simple(
///     title: 'Opções',
///     child: YourContent(),
///   ),
/// );
/// ```
class AbelyBottomSheet extends StatelessWidget {
  final String? title;
  final Widget child;
  final double? height;
  final bool isDismissible;

  const AbelyBottomSheet({
    super.key,
    this.title,
    required this.child,
    this.height,
    this.isDismissible = true,
  });

  /// Variação para bottom sheet simples.
  ///
  /// Exibe conteúdo customizado com título opcional.
  factory AbelyBottomSheet.simple({
    String? title,
    required Widget child,
    double? height,
    bool isDismissible = true,
  }) {
    return AbelyBottomSheet(
      title: title,
      child: child,
      height: height,
      isDismissible: isDismissible,
    );
  }

  /// Variação para bottom sheet com lista.
  ///
  /// Exibe lista de itens clicáveis.
  factory AbelyBottomSheet.list({
    String? title,
    required List<Widget> items,
    bool isDismissible = true,
  }) {
    return AbelyBottomSheet(
      title: title,
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) => items[index],
      ),
      isDismissible: isDismissible,
    );
  }

  /// Variação para bottom sheet com formulário.
  ///
  /// Exibe formulário com padding adequado.
  factory AbelyBottomSheet.form({
    String? title,
    required Widget form,
    bool isDismissible = true,
  }) {
    return AbelyBottomSheet(
      title: title,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: form,
        ),
      ),
      isDismissible: isDismissible,
    );
  }

  /// Variação para bottom sheet com múltiplas páginas.
  ///
  /// Usa wolt_modal_sheet para navegação entre páginas.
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

  /// Exibe o bottom sheet.
  ///
  /// Retorna o valor passado ao fechar o sheet.
  static Future<T?> show<T>(BuildContext context, AbelyBottomSheet sheet) {
    return showModalBottomSheet<T>(
      context: context,
      isDismissible: sheet.isDismissible,
      enableDrag: sheet.isDismissible,
      isScrollControlled: true,
      backgroundColor: Get.theme.semanticColors.transparent,
      builder: (context) => sheet,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Get.theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isDismissible)
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Get.theme.semanticColors.greyLight,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          if (title != null)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title!,
                      style: Get.textTheme.headlineSmall,
                    ),
                  ),
                  if (isDismissible)
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                ],
              ),
            ),
          if (title != null) const Divider(height: 1),
          Flexible(
            child: child,
          ),
        ],
      ),
    );
  }
}
