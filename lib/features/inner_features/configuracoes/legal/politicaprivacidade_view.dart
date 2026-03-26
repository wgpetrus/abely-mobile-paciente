import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/container_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Tela de política de privacidade com conteúdo estático sobre LGPD e tratamento de dados.
class PoliticaPrivacidadeView extends StatelessWidget {
  const PoliticaPrivacidadeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Política de Privacidade',
      ),
      body: SingleChildScrollView(
        child: AbelyContainer(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AbelyTitle(text: 'Introdução'),
              AbelySpacer.small(),
              Text(
                'A Abely está comprometida com a proteção da sua privacidade e dos seus dados pessoais. Esta Política de Privacidade descreve como coletamos, usamos, armazenamos e protegemos suas informações pessoais em conformidade com a Lei Geral de Proteção de Dados (LGPD - Lei 13.709/2018) e demais regulamentações aplicáveis.',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.medium(),

              AbelyTitle(text: 'Dados Coletados'),
              AbelySpacer.small(),
              Text(
                'Coletamos as seguintes categorias de dados pessoais:',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.small(),
              Text(
                '• Dados de identificação: nome completo, CPF, RG, data de nascimento\n'
                '• Dados de contato: telefone, e-mail, endereço residencial\n'
                '• Dados de saúde: histórico médico, consultas, receitas, exames\n'
                '• Dados de navegação: logs de acesso, preferências do aplicativo\n'
                '• Dados de pagamento: informações de cartão e transações financeiras',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.medium(),

              AbelyTitle(text: 'Uso dos Dados'),
              AbelySpacer.small(),
              Text(
                'Utilizamos seus dados pessoais para as seguintes finalidades:',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.small(),
              Text(
                '• Prestação de serviços médicos e agendamento de consultas\n'
                '• Comunicação sobre consultas, lembretes e notificações\n'
                '• Processamento de pagamentos e emissão de recibos\n'
                '• Melhoria dos nossos serviços e experiência do usuário\n'
                '• Cumprimento de obrigações legais e regulatórias\n'
                '• Prevenção de fraudes e garantia da segurança',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.medium(),

              AbelyTitle(text: 'Compartilhamento de Dados'),
              AbelySpacer.small(),
              Text(
                'Seus dados pessoais podem ser compartilhados nas seguintes situações:',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.small(),
              Text(
                '• Com profissionais de saúde para prestação de serviços médicos\n'
                '• Com prestadores de serviços que nos auxiliam na operação\n'
                '• Com autoridades competentes quando exigido por lei\n'
                '• Em caso de fusão, aquisição ou reestruturação empresarial\n'
                '• Mediante seu consentimento expresso para outras finalidades',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.medium(),

              AbelyTitle(text: 'Segurança dos Dados'),
              AbelySpacer.small(),
              Text(
                'Implementamos medidas técnicas e organizacionais adequadas para proteger seus dados pessoais contra acesso não autorizado, alteração, divulgação ou destruição. Utilizamos criptografia, controles de acesso, monitoramento de segurança e treinamento de equipe para garantir a proteção das suas informações.',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.medium(),

              AbelyTitle(text: 'Seus Direitos (LGPD)'),
              AbelySpacer.small(),
              Text(
                'De acordo com a LGPD, você possui os seguintes direitos:',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.small(),
              Text(
                '• Confirmação da existência de tratamento dos seus dados\n'
                '• Acesso aos seus dados pessoais\n'
                '• Correção de dados incompletos, inexatos ou desatualizados\n'
                '• Anonimização, bloqueio ou eliminação de dados desnecessários\n'
                '• Portabilidade dos dados para outro fornecedor\n'
                '• Eliminação dos dados tratados com seu consentimento\n'
                '• Revogação do consentimento\n'
                '• Oposição ao tratamento realizado com base no legítimo interesse',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.medium(),

              AbelyTitle(text: 'Cookies e Tecnologias'),
              AbelySpacer.small(),
              Text(
                'Utilizamos cookies e tecnologias similares para melhorar sua experiência no aplicativo, personalizar conteúdo, analisar o tráfego e fornecer funcionalidades de redes sociais. Você pode gerenciar suas preferências de cookies através das configurações do aplicativo.',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.medium(),

              AbelyTitle(text: 'Alterações na Política'),
              AbelySpacer.small(),
              Text(
                'Esta Política de Privacidade pode ser atualizada periodicamente para refletir mudanças em nossas práticas ou na legislação aplicável. Notificaremos você sobre alterações significativas através do aplicativo ou por e-mail.',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.medium(),

              AbelyTitle(text: 'Contato'),
              AbelySpacer.small(),
              Text(
                'Para exercer seus direitos, esclarecer dúvidas ou fazer reclamações sobre esta Política de Privacidade, entre em contato conosco:',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.small(),
              Text(
                'E-mail: privacidade@abely.com.br\n'
                'Telefone: (11) 3456-7890\n'
                'Endereço: Av. Paulista, 1000 - São Paulo/SP\n'
                'Encarregado de Dados: dpo@abely.com.br',
                style: Get.textTheme.bodyMedium,
              ),
              AbelySpacer.medium(),

              Text(
                'Última atualização: 14 de março de 2026\n'
                'Versão: 1.0',
                style: Get.textTheme.bodySmall?.copyWith(
                  color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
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