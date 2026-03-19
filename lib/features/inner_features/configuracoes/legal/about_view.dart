import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/container_widget.dart';
import 'package:abely/core/widgets/lists/listtile_widget.dart';
import 'package:abely/core/widgets/scaffold/divider_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';

/// Tela sobre o aplicativo.
class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Sobre',
        showBackButton: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(12),
        children: [
          Center(
            child: Icon(
              FluentIcons.heart_pulse_24_regular,
              size: 80,
              color: Get.theme.colorScheme.primary,
            ),
          ),
          
          AbelySpacer.medium(),
          
          AbelyTitle(
            text: 'Abely',
            subtitle: 'Versão 1.0.0',
            alignment: TextAlign.center,
          ),
          
          AbelySpacer.medium(),
          
          AbelyContainer(
            padding: EdgeInsets.all(12),
            child: Text(
              'Abely é um aplicativo mobile para pacientes de clínicas, '
              'permitindo agendamento de consultas, acompanhamento de histórico '
              'e comunicação com profissionais de saúde.',
              textAlign: TextAlign.center,
              style: Get.textTheme.bodyMedium,
            ),
          ),
          
          AbelySpacer.large(),
          AbelyDivider(),
          AbelySpacer.medium(),
          
          AbelyTitle(
            text: 'Informações Legais',
          ),
          AbelySpacer.small(),
          
          AbelyListTile(
            title: 'Termos de Uso',
            subtitle: 'Leia os termos de uso do aplicativo',
            leading: Icon(
              FluentIcons.document_text_24_regular,
              color: Get.theme.colorScheme.primary,
            ),
            trailing: Icon(
              FluentIcons.chevron_right_24_regular,
              size: 16,
            ),
            onTap: () => _abrirTermosDeUso(),
          ),
          
          AbelySpacer.small(),
          
          AbelyListTile(
            title: 'Política de Privacidade',
            subtitle: 'Saiba como protegemos seus dados',
            leading: Icon(
              FluentIcons.shield_24_regular,
              color: Get.theme.colorScheme.primary,
            ),
            trailing: Icon(
              FluentIcons.chevron_right_24_regular,
              size: 16,
            ),
            onTap: () => _abrirPoliticaPrivacidade(),
          ),
          
          AbelySpacer.medium(),
          AbelyDivider(),
          AbelySpacer.medium(),
          
          AbelyTitle(
            text: 'Suporte',
          ),
          AbelySpacer.small(),
          
          AbelyListTile(
            title: 'Contato',
            subtitle: 'Entre em contato conosco',
            leading: Icon(
              FluentIcons.mail_24_regular,
              color: Get.theme.colorScheme.primary,
            ),
            trailing: Icon(
              FluentIcons.chevron_right_24_regular,
              size: 16,
            ),
            onTap: () => _abrirContato(),
          ),
          
          AbelySpacer.large(),
          
          Center(
            child: Text(
              '© 2026 Abely. Todos os direitos reservados.',
              style: Get.textTheme.bodySmall?.copyWith(
                color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  /// Abre termos de uso (futuro).
  void _abrirTermosDeUso() {
    AbelySnackbar.info('Termos de uso em breve');
  }

  /// Abre política de privacidade (futuro).
  void _abrirPoliticaPrivacidade() {
    AbelySnackbar.info('Política de privacidade em breve');
  }

  /// Abre contato (futuro).
  void _abrirContato() {
    AbelySnackbar.info('Contato em breve');
  }
}
