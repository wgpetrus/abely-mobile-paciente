import 'package:abely/core/widgets/dialogs/dialog_widget.dart';
import 'package:abely/core/widgets/lists/listtile_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/divider_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/features/core_features/auth/authenticate/login/login_view.dart';
import 'package:abely/features/inner_features/home/tabs/perfil_controller.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

/// Aba Perfil da tela principal.
class PerfilTab extends StatelessWidget {
  const PerfilTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PerfilController>();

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
            AbelyAppBar.simple(
              title: 'Perfil',
              showBackButton: false,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    AbelySpacer.medium(),
                    
                    // avatar do usuário
              AbelyAvatar.xlarge(
                imageUrl: fotoPerfil,
                name: nomeCompleto,
                hasBorder: true,
              ),

              AbelySpacer.medium(),

              // nome e email do usuário
              AbelyTitle(
                text: nomeCompleto,
                subtitle: email,
                alignment: TextAlign.center,
              ),

              AbelySpacer.large(),

              // seção de dados pessoais
              AbelyListTile(
                title: 'Meus Dados',
                subtitle: 'Editar informações pessoais',
                leading: const Icon(FontAwesomeIcons.user),
                trailing: const Icon(FontAwesomeIcons.chevronRight),
                onTap: controller.navegarParaEditarPerfil,
              ),

              AbelyDivider(),

              AbelyListTile(
                title: 'Documentos',
                subtitle: 'Gerenciar documentos',
                leading: const Icon(FontAwesomeIcons.idCard),
                trailing: const Icon(FontAwesomeIcons.chevronRight),
                onTap: controller.navegarParaEditarDocumentos,
              ),

              AbelyDivider(),

              AbelyListTile(
                title: 'Anamnese',
                subtitle: 'Histórico médico',
                leading: const Icon(FontAwesomeIcons.clipboardList),
                trailing: const Icon(FontAwesomeIcons.chevronRight),
                onTap: controller.navegarParaEditarAnamnese,
              ),

              AbelySpacer.large(),

              // seção de configurações
              AbelyListTile(
                title: 'Notificações',
                subtitle: 'Gerenciar notificações',
                leading: const Icon(FontAwesomeIcons.bell),
                trailing: const Icon(FontAwesomeIcons.chevronRight),
                onTap: controller.navegarParaNotificacoes,
              ),

              AbelyDivider(),

              AbelyListTile(
                title: 'Configurações',
                subtitle: 'Preferências do aplicativo',
                leading: const Icon(FontAwesomeIcons.gear),
                trailing: const Icon(FontAwesomeIcons.chevronRight),
                onTap: controller.navegarParaConfiguracoes,
              ),

              AbelySpacer.large(),

              // seção de informações
              AbelyListTile(
                title: 'Sobre',
                subtitle: 'Informações do aplicativo',
                leading: const Icon(FontAwesomeIcons.circleInfo),
                trailing: const Icon(FontAwesomeIcons.chevronRight),
                onTap: controller.navegarParaSobre,
              ),

              AbelySpacer.large(),

                    // logout
                    AbelyListTile(
                      title: 'Sair',
                      subtitle: 'Encerrar sessão',
                      leading: Icon(
                        FontAwesomeIcons.rightFromBracket,
                        color: Get.theme.colorScheme.error,
                      ),
                      trailing: const Icon(FontAwesomeIcons.chevronRight),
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
          Get.back();
          Get.offAll(() => const LoginView());
        },
      ),
    );
  }
}
