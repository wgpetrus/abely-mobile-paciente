import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/lists/emptystate_widget.dart';
import 'package:abely/core/widgets/lists/listtile_widget.dart';
import 'package:abely/core/widgets/badge_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/features/inner_features/configuracoes/notifications/notifications_controller.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// Tela de notificações do usuário.
class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotificationsController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Notificações',
        showBackButton: true,
      ),
      body: Obx(() {
        if (controller.carregando.value) {
          return AbelyLoading.fullScreen();
        }

        if (controller.notificacoes.isEmpty) {
          return AbelyEmptyState(
            icon: FontAwesomeIcons.bell,
            message: 'Nenhuma notificação ainda',
          );
        }

        return ListView.separated(
          padding: EdgeInsets.all(12),
          itemCount: controller.notificacoes.length,
          separatorBuilder: (context, index) => AbelySpacer.small(),
          itemBuilder: (context, index) {
            final notificacao = controller.notificacoes[index];
            final data = notificacao['data'] as DateTime;
            final lida = notificacao['lida'] as bool;

            return AbelyListTile(
              title: notificacao['titulo'],
              subtitle: '${notificacao['mensagem']}\n${_formatarData(data)}',
              leading: _obterIcone(notificacao['tipo']),
              trailing: lida
                  ? null
                  : AbelyBadge.info(
                      text: 'Nova',
                    ),
              onTap: () => controller.aoTocarNotificacao(notificacao),
            );
          },
        );
      }),
    );
  }

  /// Formata data da notificação.
  String _formatarData(DateTime data) {
    final agora = DateTime.now();
    final diferenca = agora.difference(data);

    if (diferenca.inMinutes < 60) {
      return 'Há ${diferenca.inMinutes} minutos';
    } else if (diferenca.inHours < 24) {
      return 'Há ${diferenca.inHours} horas';
    } else if (diferenca.inDays < 7) {
      return 'Há ${diferenca.inDays} dias';
    } else {
      return DateFormat('dd/MM/yyyy HH:mm').format(data);
    }
  }

  /// Retorna ícone baseado no tipo de notificação.
  Widget _obterIcone(String tipo) {
    IconData icone;
    
    switch (tipo) {
      case 'agendamento':
        icone = FontAwesomeIcons.calendarCheck;
        break;
      case 'lembrete':
        icone = FontAwesomeIcons.clock;
        break;
      case 'exame':
        icone = FontAwesomeIcons.fileMedical;
        break;
      case 'informativo':
        icone = FontAwesomeIcons.circleInfo;
        break;
      case 'promocao':
        icone = FontAwesomeIcons.tag;
        break;
      case 'avaliacao':
        icone = FontAwesomeIcons.star;
        break;
      default:
        icone = FontAwesomeIcons.bell;
    }

    return Icon(
      icone,
      color: Get.theme.colorScheme.primary,
    );
  }
}
