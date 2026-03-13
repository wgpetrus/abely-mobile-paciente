import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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
///     NavigationItem(icon: FontAwesomeIcons.house, label: 'Início'),
///     NavigationItem(icon: FontAwesomeIcons.userDoctor, label: 'Profissionais'),
///     NavigationItem(icon: FontAwesomeIcons.calendar, label: 'Agendamentos'),
///     NavigationItem(icon: FontAwesomeIcons.heart, label: 'Favoritos'),
///     NavigationItem(icon: FontAwesomeIcons.user, label: 'Perfil'),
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
      indicatorColor: Get.theme.colorScheme.primary.withOpacity(0.12),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
      destinations: items
          .map(
            (item) => NavigationDestination(
              icon: FaIcon(
                item.icon,
                size: 20,
              ),
              selectedIcon: FaIcon(
                item.icon,
                size: 20,
                color: Get.theme.colorScheme.primary,
              ),
              label: item.label,
            ),
          )
          .toList(),
    );
  }
}
