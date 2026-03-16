import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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
class PaymentSuccessView extends StatelessWidget {
  const PaymentSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    // Recebe dados do agendamento via Get.arguments
    final agendamento = Get.arguments as Map<String, dynamic>?;

    return Scaffold(
      backgroundColor: Get.theme.colorScheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AbelySpacer.xlarge(),
              AbelySpacer.large(),
              
              // Ícone grande de sucesso
              Icon(
                FontAwesomeIcons.circleCheck,
                size: 80,
                color: Get.theme.colorScheme.primary,
              ),
              
              AbelySpacer.large(),
              
              // Título
              AbelyTitle(
                text: 'Agendamento Confirmado!',
                alignment: TextAlign.center,
              ),
              
              AbelySpacer.medium(),
              
              // Texto descritivo
              Text(
                'Seu agendamento foi confirmado com sucesso. '
                'Você receberá um e-mail com os detalhes da consulta.',
                textAlign: TextAlign.center,
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: Get.theme.colorScheme.onBackground.withOpacity(0.7),
                ),
              ),
              
              AbelySpacer.xlarge(),
              
              // Card com resumo do agendamento
              if (agendamento != null) ...[
                AbelyCard(
                  hasShadow: true,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        // Badge de status
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AbelyBadge.success(
                              text: 'Confirmado',
                              icon: FontAwesomeIcons.check,
                            ),
                          ],
                        ),
                        
                        AbelySpacer.medium(),
                        
                        // Avatar do médico
                        AbelyAvatar.large(
                          imageUrl: agendamento['medicoFoto'],
                          name: agendamento['medicoNome'] ?? '',
                        ),
                        
                        AbelySpacer.small(),
                        
                        // Nome do médico
                        Text(
                          agendamento['medicoNome'] ?? '',
                          style: Get.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        
                        AbelySpacer.small(),
                        
                        // Especialidade
                        Text(
                          agendamento['especialidade'] ?? '',
                          style: Get.textTheme.bodyMedium?.copyWith(
                            color: Get.theme.colorScheme.onBackground.withOpacity(0.6),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        
                        AbelySpacer.medium(),
                        
                        // Data e hora
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              FontAwesomeIcons.calendar,
                              size: 16,
                              color: Get.theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              agendamento['dataFormatada'] ?? '',
                              style: Get.textTheme.bodyMedium,
                            ),
                            const SizedBox(width: 16),
                            Icon(
                              FontAwesomeIcons.clock,
                              size: 16,
                              color: Get.theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              agendamento['horario'] ?? '',
                              style: Get.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                        
                        AbelySpacer.medium(),
                        
                        // Valor
                        if (agendamento['valor'] != null) ...[
                          Text(
                            'Valor pago',
                            style: Get.textTheme.bodySmall?.copyWith(
                              color: Get.theme.colorScheme.onBackground.withOpacity(0.6),
                            ),
                          ),
                          const SizedBox(height: 4),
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
              
              // Botão Ver Meus Agendamentos
              AbelyButton.primary(
                text: 'Ver Meus Agendamentos',
                onPressed: () => Get.offAll(
                  () => const HomeView(),
                  arguments: {'indiceInicial': 2},
                ),
                fullWidth: true,
              ),
              
              AbelySpacer.medium(),
              
              // Botão Voltar para Início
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
