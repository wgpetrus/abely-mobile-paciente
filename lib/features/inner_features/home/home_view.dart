import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'package:abely/core/widgets/navigation/bottomnav_widget.dart';
import 'package:abely/features/inner_features/home/home_binding.dart';
import 'package:abely/features/inner_features/home/home_controller.dart';
import 'package:abely/features/inner_features/home/tabs/inicio_tab.dart';
import 'package:abely/features/inner_features/home/tabs/perfil_tab.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';

/// Tela principal do aplicativo com navegação por abas.
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    HomeBinding().dependencies();
    
    final controller = Get.find<HomeController>();

    if (Get.arguments != null && Get.arguments is Map<String, dynamic>) {
      final args = Get.arguments as Map<String, dynamic>;
      if (args.containsKey('indiceInicial')) {
        controller.mudar_aba(args['indiceInicial'] as int);
      }
    }

    return Obx(
      () => Scaffold(
        backgroundColor: Get.isDarkMode 
            ? AppColors.backgroundDark 
            : AppColors.primary50,
        body: IndexedStack(
          index: controller.indice_atual.value,
          children: const [
            InicioTab(),
            SizedBox.shrink(),
            SizedBox.shrink(),
            SizedBox.shrink(),
            PerfilTab(),
          ],
        ),
        bottomNavigationBar: AbelyBottomNav(
          currentIndex: controller.indice_atual.value,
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
          onTap: (index) {
            if (index == 0 || index == 4) {
              controller.mudar_aba(index);
            } else {
              AbelySnackbar.info('Em desenvolvimento');
            }
          },
        ),
      ),
    );
  }
}
