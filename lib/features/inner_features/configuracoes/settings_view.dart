import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/lists/listtile_widget.dart';
import 'package:abely/core/widgets/inputs/switch_widget.dart';
import 'package:abely/core/widgets/scaffold/divider_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/features/inner_features/configuracoes/settings_controller.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// Tela de configurações do aplicativo.
class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingsController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Configurações',
        showBackButton: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          AbelyTitle(
            text: 'Notificações',
          ),
          AbelySpacer.small(),
          
          Obx(() => AbelySwitch(
            label: 'Notificações Push',
            value: controller.notificacoesPush.value,
            onChanged: controller.alternarNotificacoesPush,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelySwitch(
            label: 'Notificações por Email',
            value: controller.notificacoesEmail.value,
            onChanged: controller.alternarNotificacoesEmail,
          )),
          
          AbelySpacer.medium(),
          AbelyDivider(),
          AbelySpacer.medium(),
          
          AbelyTitle(
            text: 'Preferências',
          ),
          AbelySpacer.small(),
          
          AbelyListTile(
            title: 'Idioma',
            subtitle: 'Português (Brasil)',
            leading: Icon(
              FontAwesomeIcons.language,
              color: Get.theme.colorScheme.primary,
            ),
            trailing: Icon(
              FontAwesomeIcons.chevronRight,
              size: 16,
            ),
            onTap: controller.navegarParaIdioma,
          ),
          
          AbelySpacer.small(),
          
          AbelyListTile(
            title: 'Tema',
            subtitle: 'Claro',
            leading: Icon(
              FontAwesomeIcons.palette,
              color: Get.theme.colorScheme.primary,
            ),
            trailing: Icon(
              FontAwesomeIcons.chevronRight,
              size: 16,
            ),
            onTap: controller.navegarParaTema,
          ),
          
          AbelySpacer.medium(),
          AbelyDivider(),
          AbelySpacer.medium(),
          
          AbelyTitle(
            text: 'Privacidade e Segurança',
          ),
          AbelySpacer.small(),
          
          AbelyListTile(
            title: 'Privacidade',
            subtitle: 'Gerencie suas preferências de privacidade',
            leading: Icon(
              FontAwesomeIcons.lock,
              color: Get.theme.colorScheme.primary,
            ),
            trailing: Icon(
              FontAwesomeIcons.chevronRight,
              size: 16,
            ),
            onTap: controller.navegarParaPrivacidade,
          ),
        ],
      ),
    );
  }
}
