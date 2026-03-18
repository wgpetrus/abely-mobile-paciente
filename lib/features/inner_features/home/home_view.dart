import 'package:abely/core/widgets/navigation/bottomnav_widget.dart';
import 'package:abely/features/inner_features/home/home_binding.dart';
import 'package:abely/features/inner_features/home/home_controller.dart';
import 'package:abely/features/inner_features/home/tabs/agendamentos_tab.dart';
import 'package:abely/features/inner_features/home/tabs/favoritos_tab.dart';
import 'package:abely/features/inner_features/home/tabs/inicio_tab.dart';
import 'package:abely/features/inner_features/home/tabs/profissionais_tab.dart';
import 'package:abely/features/inner_features/home/tabs/perfil_tab.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';

/// Tela principal do aplicativo com navegação por abas.
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // Binding registra todos os controllers automaticamente
    HomeBinding().dependencies();
    
    final controller = Get.find<HomeController>();

    // Verifica se há índice inicial nos argumentos
    if (Get.arguments != null && Get.arguments is Map<String, dynamic>) {
      final args = Get.arguments as Map<String, dynamic>;
      if (args.containsKey('indiceInicial')) {
        controller.mudarAba(args['indiceInicial'] as int);
      }
    }

    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: controller.indiceAtual.value,
          children: const [
            InicioTab(),
            ProfissionaisTab(),
            AgendamentosTab(),
            FavoritosTab(),
            PerfilTab(),
          ],
        ),
        bottomNavigationBar: AbelyBottomNav(
          currentIndex: controller.indiceAtual.value,
          items: [
            NavigationItem(
              icon: FluentIcons.home_24_regular,
              label: 'Início',
            ),
            NavigationItem(
              icon: FluentIcons.doctor_24_regular,
              label: 'Profissionais',
            ),
            NavigationItem(
              icon: FluentIcons.calendar_24_regular,
              label: 'Agendamentos',
            ),
            NavigationItem(
              icon: FluentIcons.heart_24_regular,
              label: 'Favoritos',
            ),
            NavigationItem(
              icon: FluentIcons.person_24_regular,
              label: 'Perfil',
            ),
          ],
          onTap: controller.mudarAba,
        ),
      ),
    );
  }
}
