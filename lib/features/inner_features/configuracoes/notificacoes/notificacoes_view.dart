import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/lists/emptystate_widget.dart';
import 'package:abely/core/widgets/lists/listtile_widget.dart';
import 'package:abely/core/widgets/badge_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/features/inner_features/configuracoes/notificacoes/notificacoes_controller.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';

/// Tela de notificações do usuário.
class NotificacoesView extends StatelessWidget {
  const NotificacoesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotificacoesController());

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
            icon: FluentIcons.alert_24_regular,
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
              subtitle: '${notificacao['mensagem']}\n${_formatar_data(data)}',
              leading: _obter_icone(notificacao['tipo']),
              trailing: lida
                  ? null
                  : AbelyBadge.info(
                      text: 'Nova',
                    ),
              onTap: () => controller.ao_tocar_notificacao(notificacao),
            );
          },
        );
      }),
    );
  }

  /// Formata data da notificação.
  String _formatar_data(DateTime data) {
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
  Widget _obter_icone(String tipo) {
    IconData icone;
    
    switch (tipo) {
      case 'agendamento':
        icone = FluentIcons.calendar_checkmark_24_regular;
        break;
      case 'lembrete':
        icone = FluentIcons.clock_24_regular;
        break;
      case 'exame':
        icone = FluentIcons.document_heart_24_regular;
        break;
      case 'informativo':
        icone = FluentIcons.info_24_regular;
        break;
      case 'promocao':
        icone = FluentIcons.tag_24_regular;
        break;
      case 'avaliacao':
        icone = FluentIcons.star_24_regular;
        break;
      default:
        icone = FluentIcons.alert_24_regular;
    }

    return Icon(
      icone,
      color: Get.theme.colorScheme.primary,
    );
  }
}
