import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Item de navegação para AbelyBottomNav.
class NavigationItem {
  final IconData icon;
  final String label;

  const NavigationItem({
    required this.icon,
    required this.label,
  });
}

/// Barra de navegação inferior padronizada.
///
/// Suporta até 5 itens de navegação com ícones e labels.
/// Destaca o item selecionado baseado no currentIndex.
///
/// Exemplo:
/// ```dart
/// AbelyBottomNav(
///   currentIndex: 0,
///   items: [
///     NavigationItem(icon: FluentIcons.home_24_regular, label: 'Início'),
///     NavigationItem(icon: FluentIcons.doctor_24_regular, label: 'Profissionais'),
///     NavigationItem(icon: FluentIcons.calendar_24_regular, label: 'Agendamentos'),
///     NavigationItem(icon: FluentIcons.heart_24_regular, label: 'Favoritos'),
///     NavigationItem(icon: FluentIcons.person_24_regular, label: 'Perfil'),
///   ],
///   onTap: (index) {
///     // Navegar para a aba selecionada
///   },
/// )
/// ```
class AbelyBottomNav extends StatelessWidget {
  final int currentIndex;
  final List<NavigationItem> items;
  final void Function(int) onTap;

  const AbelyBottomNav({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      backgroundColor: Get.theme.colorScheme.surface,
      indicatorColor: Get.theme.colorScheme.primary.withValues(alpha: 0.15),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
      elevation: 8,
      shadowColor: Get.theme.colorScheme.shadow.withValues(alpha: 0.1),
      height: 64,
      destinations: items
          .map(
            (item) => NavigationDestination(
              icon: Icon(
                item.icon,
                size: 22,
                color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              selectedIcon: Icon(
                item.icon,
                size: 22,
                color: Get.theme.colorScheme.primary,
              ),
              label: item.label,
            ),
          )
          .toList(),
    );
  }
}
