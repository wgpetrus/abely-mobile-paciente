import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/lists/listtile_widget.dart';
import 'package:abely/core/widgets/inputs/switch_widget.dart';
import 'package:abely/core/widgets/scaffold/divider_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/features/inner_features/configuracoes/configuracoes_controller.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';

/// Tela de configurações do aplicativo.
class ConfiguracoesView extends StatelessWidget {
  const ConfiguracoesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ConfiguracoesController());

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
            value: controller.notificacoes_push.value,
            onChanged: controller.alternar_notificacoes_push,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelySwitch(
            label: 'Notificações por Email',
            value: controller.notificacoes_email.value,
            onChanged: controller.alternar_notificacoes_email,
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
              FluentIcons.local_language_24_regular,
              color: Get.theme.colorScheme.primary,
            ),
            trailing: Icon(
              FluentIcons.chevron_right_24_regular,
              size: 16,
            ),
            onTap: controller.navegar_para_idioma,
          ),
          
          AbelySpacer.small(),
          
          AbelyListTile(
            title: 'Tema',
            subtitle: 'Claro',
            leading: Icon(
              FluentIcons.color_24_regular,
              color: Get.theme.colorScheme.primary,
            ),
            trailing: Icon(
              FluentIcons.chevron_right_24_regular,
              size: 16,
            ),
            onTap: controller.navegar_para_tema,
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
              FluentIcons.lock_closed_24_regular,
              color: Get.theme.colorScheme.primary,
            ),
            trailing: Icon(
              FluentIcons.chevron_right_24_regular,
              size: 16,
            ),
            onTap: controller.navegar_para_privacidade,
          ),
        ],
      ),
    );
  }
}
