import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/badge_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/helpers/money_formatter.dart';
import 'package:abely/features/inner_features/home/home_view.dart';

/// Tela de confirmação de pagamento bem-sucedido.
/// 
/// Exibe feedback positivo após conclusão do pagamento e oferece
/// navegação para agendamentos ou início.
class SucessoPagamentoView extends StatelessWidget {
  const SucessoPagamentoView({super.key});

  @override
  Widget build(BuildContext context) {
    final agendamento = Get.arguments as Map<String, dynamic>?;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AbelySpacer.xlarge(),
              AbelySpacer.large(),
              Icon(
                FluentIcons.checkmark_circle_24_filled,
                size: 80,
                color: Get.theme.colorScheme.primary,
              ),
              
              AbelySpacer.large(),
              AbelyTitle(
                text: 'Agendamento Confirmado!',
                alignment: TextAlign.center,
              ),
              
              AbelySpacer.medium(),
              Text(
                'Seu agendamento foi confirmado com sucesso. '
                'Você receberá um e-mail com os detalhes da consulta.',
                textAlign: TextAlign.center,
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: Get.theme.colorScheme.onBackground.withOpacity(0.7),
                ),
              ),
              
              AbelySpacer.xlarge(),
              if (agendamento != null) ...[
                AbelyCard(
                  hasShadow: true,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AbelyBadge.success(
                              text: 'Confirmado',
                              icon: FluentIcons.checkmark_24_regular,
                            ),
                          ],
                        ),
                        
                        AbelySpacer.medium(),
                        AbelyAvatar.large(
                          imageUrl: agendamento['medicoFoto'],
                          name: agendamento['medicoNome'] ?? '',
                        ),
                        
                        AbelySpacer.small(),
                        Text(
                          agendamento['medicoNome'] ?? '',
                          style: Get.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        
                        AbelySpacer.small(),
                        Text(
                          agendamento['especialidade'] ?? '',
                          style: Get.textTheme.bodyMedium?.copyWith(
                            color: Get.theme.colorScheme.onBackground.withOpacity(0.6),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        
                        AbelySpacer.medium(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              FluentIcons.calendar_24_regular,
                              size: 16,
                              color: Get.theme.colorScheme.primary,
                            ),
                            AbelySpacer.horizontalSmall(),
                            Text(
                              agendamento['dataFormatada'] ?? '',
                              style: Get.textTheme.bodyMedium,
                            ),
                            AbelySpacer.horizontalMedium(),
                            Icon(
                              FluentIcons.clock_24_regular,
                              size: 16,
                              color: Get.theme.colorScheme.primary,
                            ),
                            AbelySpacer.horizontalSmall(),
                            Text(
                              agendamento['horario'] ?? '',
                              style: Get.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                        
                        AbelySpacer.medium(),
                        if (agendamento['valor'] != null) ...[
                          Text(
                            'Valor pago',
                            style: Get.textTheme.bodySmall?.copyWith(
                              color: Get.theme.colorScheme.onBackground.withOpacity(0.6),
                            ),
                          ),
                          AbelySpacer.small(),
                          Text(
                            MoneyFormatter.format(agendamento['valor']),
                            style: Get.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Get.theme.colorScheme.primary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
              
              AbelySpacer.xlarge(),
              AbelyButton.primary(
                text: 'Ver Meus Agendamentos',
                onPressed: () => Get.offAll(
                  () => const HomeView(),
                  arguments: {'indiceInicial': 2},
                ),
                fullWidth: true,
              ),
              
              AbelySpacer.medium(),
              AbelyButton.text(
                text: 'Voltar para Início',
                onPressed: () => Get.offAll(
                  () => const HomeView(),
                  arguments: {'indiceInicial': 0},
                ),
              ),
              
              AbelySpacer.large(),
            ],
          ),
        ),
      ),
    );
  }
}
