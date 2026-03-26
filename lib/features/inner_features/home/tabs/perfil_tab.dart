import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/dialogs/dialog_widget.dart';
import 'package:abely/core/widgets/lists/listtile_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/divider_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/controllers/theme_controller.dart';
import 'package:abely/features/core_features/auth/authenticate/login/login_view.dart';
import 'package:abely/features/inner_features/configuracoes/notifications/notifications_view.dart';
import 'package:abely/features/inner_features/pagamentos/history/paymenthistory_view.dart';
import 'package:abely/features/inner_features/consultas/prescriptions/prescriptions_view.dart';
import 'package:abely/features/inner_features/configuracoes/legal/privacypolicy_view.dart';
import 'package:abely/features/inner_features/configuracoes/legal/termsofuse_view.dart';
import 'package:abely/features/inner_features/clinica/emergency/emergency_view.dart';
import 'package:abely/features/inner_features/clinica/map/clinicmap_view.dart';
import 'package:abely/features/inner_features/home/tabs/perfil_controller.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';

/// Aba Perfil da tela principal.
class PerfilTab extends StatelessWidget {
  const PerfilTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PerfilController>();
    final themeController = Get.find<ThemeController>();

    return Obx(
      () {
        if (controller.carregando.value) {
          return AbelyLoading.fullScreen();
        }

        final usuario = controller.usuario;
        final nomeCompleto = usuario['nomeCompleto'] ?? '';
        final email = usuario['email'] ?? '';
        final fotoPerfil = usuario['fotoPerfil'];

        return Column(
          children: [
            AbelyAppBar.withActions(
              title: 'Perfil',
              showBackButton: false,
              actions: [_buildNotificationIcon()],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    AbelySpacer.medium(),
                    
              AbelyAvatar.xlarge(
                imageUrl: fotoPerfil,
                name: nomeCompleto,
                hasBorder: true,
              ),

              AbelySpacer.medium(),

              AbelyTitle(
                text: nomeCompleto,
                subtitle: email,
                alignment: TextAlign.center,
              ),

              AbelySpacer.large(),

              AbelyListTile(
                title: 'Meus Dados',
                subtitle: 'Editar informações pessoais',
                leading: const Icon(FluentIcons.person_24_regular),
                trailing: const Icon(FluentIcons.chevron_right_24_regular),
                onTap: controller.navegarParaEditarPerfil,
              ),

              AbelyDivider(),

              AbelyListTile(
                title: 'Documentos',
                subtitle: 'Gerenciar documentos',
                leading: const Icon(FluentIcons.card_ui_24_regular),
                trailing: const Icon(FluentIcons.chevron_right_24_regular),
                onTap: controller.navegarParaEditarDocumentos,
              ),

              AbelyDivider(),

              AbelyListTile(
                title: 'Anamnese',
                subtitle: 'Histórico médico',
                leading: const Icon(FluentIcons.clipboard_text_ltr_24_regular),
                trailing: const Icon(FluentIcons.chevron_right_24_regular),
                onTap: controller.navegarParaEditarAnamnese,
              ),

              AbelySpacer.large(),

              AbelyListTile(
                title: 'Histórico de Pagamentos',
                subtitle: 'Ver pagamentos realizados',
                leading: const Icon(FluentIcons.receipt_24_regular),
                trailing: const Icon(FluentIcons.chevron_right_24_regular),
                onTap: () => Get.to(() => const PaymentHistoryView()),
              ),

              AbelyDivider(),

              AbelyListTile(
                title: 'Minhas Receitas',
                subtitle: 'Receitas médicas digitais',
                leading: const Icon(FluentIcons.document_text_24_regular),
                trailing: const Icon(FluentIcons.chevron_right_24_regular),
                onTap: () => Get.to(() => const PrescriptionsView()),
              ),

              AbelyDivider(),

              AbelyListTile(
                title: 'Notificações',
                subtitle: 'Gerenciar notificações',
                leading: const Icon(FluentIcons.alert_24_regular),
                trailing: const Icon(FluentIcons.chevron_right_24_regular),
                onTap: controller.navegarParaNotificacoes,
              ),

              AbelyDivider(),

              AbelyListTile(
                title: 'Configurações',
                subtitle: 'Preferências do aplicativo',
                leading: const Icon(FluentIcons.settings_24_regular),
                trailing: const Icon(FluentIcons.chevron_right_24_regular),
                onTap: controller.navegarParaConfiguracoes,
              ),

              AbelyDivider(),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    Icon(
                      FluentIcons.weather_moon_24_regular,
                      color: Get.theme.colorScheme.onSurface,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tema Escuro',
                            style: Get.textTheme.bodyLarge,
                          ),
                          Text(
                            'Ativar modo escuro',
                            style: Get.textTheme.bodySmall?.copyWith(
                              color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Obx(
                      () => Switch(
                        value: themeController.isDark,
                        onChanged: (_) => themeController.toggleTheme(),
                        activeTrackColor: Get.theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),

              AbelySpacer.large(),

              AbelyListTile(
                title: 'Emergência',
                subtitle: 'Contatos de emergência',
                leading: Icon(
                  FluentIcons.add_circle_24_regular,
                  color: Get.theme.colorScheme.error,
                ),
                trailing: const Icon(FluentIcons.chevron_right_24_regular),
                onTap: () => Get.to(() => const EmergencyView()),
              ),

              AbelyDivider(),

              AbelyListTile(
                title: 'Localização da Clínica',
                subtitle: 'Endereço e como chegar',
                leading: const Icon(FluentIcons.location_24_regular),
                trailing: const Icon(FluentIcons.chevron_right_24_regular),
                onTap: () => Get.to(() => const ClinicMapView()),
              ),

              AbelyDivider(),

              AbelyListTile(
                title: 'Sobre',
                subtitle: 'Informações do aplicativo',
                leading: const Icon(FluentIcons.info_24_regular),
                trailing: const Icon(FluentIcons.chevron_right_24_regular),
                onTap: controller.navegarParaSobre,
              ),

              AbelyDivider(),

              AbelyListTile(
                title: 'Termos de Uso',
                subtitle: 'Termos e condições',
                leading: const Icon(FluentIcons.document_text_24_regular),
                trailing: const Icon(FluentIcons.chevron_right_24_regular),
                onTap: () => Get.to(() => const TermsOfUseView()),
              ),

              AbelyDivider(),

              AbelyListTile(
                title: 'Política de Privacidade',
                subtitle: 'Proteção de dados e LGPD',
                leading: const Icon(FluentIcons.shield_24_regular),
                trailing: const Icon(FluentIcons.chevron_right_24_regular),
                onTap: () => Get.to(() => const PrivacyPolicyView()),
              ),

              AbelySpacer.large(),

                    AbelyListTile(
                      title: 'Sair',
                      subtitle: 'Encerrar sessão',
                      leading: Icon(
                        FluentIcons.sign_out_24_regular,
                        color: Get.theme.colorScheme.error,
                      ),
                      trailing: const Icon(FluentIcons.chevron_right_24_regular),
                      onTap: () => _mostrarDialogLogout(context, controller),
                    ),

                    AbelySpacer.xlarge(),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  /// Exibe dialog de confirmação de logout.
  void _mostrarDialogLogout(
      BuildContext context, PerfilController controller) {
    AbelyDialog.show(
      context,
      AbelyDialog.confirm(
        message: 'Deseja realmente sair da sua conta?',
        onConfirm: () {
          // fecha o dialog e aguarda antes de navegar
          Navigator.of(context).pop();
          Future.delayed(const Duration(milliseconds: 100), () {
            controller.realizarLogout();
          });
        },
      ),
    );
  }

  /// Constrói ícone de notificações com badge de contagem.
  Widget _buildNotificationIcon() {
    final contagemNaoLidas = MockData.getContagemNotificacoesNaoLidas();
    
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          icon: const Icon(FluentIcons.alert_24_regular),
          color: Get.theme.colorScheme.onPrimary,
          onPressed: () => Get.to(() => const NotificationsView()),
        ),
        if (contagemNaoLidas > 0)
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.error,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(
                minWidth: 18,
                minHeight: 18,
              ),
              child: Text(
                contagemNaoLidas > 99 ? '99+' : contagemNaoLidas.toString(),
                style: Get.textTheme.bodySmall?.copyWith(
                  color: Get.theme.colorScheme.onError,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}
