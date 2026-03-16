import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/container_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Tela de exibição dos Termos de Uso do aplicativo.
///
/// Conteúdo estático sem controller.
class TermsOfUseView extends StatelessWidget {
  const TermsOfUseView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Termos de Uso',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        child: AbelyContainer(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildIntroduction(),
              AbelySpacer.large(),
              _buildSection(
                'Aceitação dos Termos',
                'Ao acessar e usar o aplicativo Abely, você concorda em cumprir e estar vinculado aos seguintes termos e condições de uso. Se você não concordar com qualquer parte destes termos, não deverá usar nosso aplicativo.',
              ),
              AbelySpacer.large(),
              _buildSection(
                'Uso do Aplicativo',
                'O Abely é uma plataforma que facilita o agendamento de consultas médicas e o gerenciamento de informações de saúde. Você concorda em usar o aplicativo apenas para fins legais e de acordo com estes Termos de Uso.',
              ),
              AbelySpacer.large(),
              _buildSection(
                'Cadastro e Conta',
                'Para utilizar determinadas funcionalidades do aplicativo, você precisará criar uma conta. Você é responsável por manter a confidencialidade de suas credenciais de acesso e por todas as atividades que ocorram em sua conta. Você concorda em notificar imediatamente a Abely sobre qualquer uso não autorizado de sua conta.',
              ),
              AbelySpacer.large(),
              _buildSection(
                'Agendamentos e Consultas',
                'O Abely facilita o agendamento de consultas com profissionais de saúde. No entanto, não somos responsáveis pela qualidade dos serviços prestados pelos profissionais. Cancelamentos e reagendamentos estão sujeitos às políticas de cada profissional ou clínica.',
              ),
              AbelySpacer.large(),
              _buildSection(
                'Pagamentos',
                'Os pagamentos realizados através do aplicativo são processados por provedores de pagamento terceirizados. A Abely não armazena informações completas de cartão de crédito. Você concorda em fornecer informações de pagamento precisas e atualizadas.',
              ),
              AbelySpacer.large(),
              _buildSection(
                'Responsabilidades do Usuário',
                'Você concorda em não usar o aplicativo para qualquer finalidade ilegal ou não autorizada. Você não deve transmitir vírus, worms ou qualquer código de natureza destrutiva. Você é responsável por todas as informações que fornece através do aplicativo.',
              ),
              AbelySpacer.large(),
              _buildSection(
                'Propriedade Intelectual',
                'Todo o conteúdo presente no aplicativo, incluindo textos, gráficos, logotipos, ícones, imagens e software, é propriedade da Abely ou de seus fornecedores de conteúdo e está protegido por leis de direitos autorais.',
              ),
              AbelySpacer.large(),
              _buildSection(
                'Limitação de Responsabilidade',
                'A Abely não será responsável por quaisquer danos diretos, indiretos, incidentais, especiais ou consequenciais resultantes do uso ou da incapacidade de usar o aplicativo. Não garantimos que o aplicativo estará sempre disponível, ininterrupto ou livre de erros.',
              ),
              AbelySpacer.large(),
              _buildSection(
                'Modificações dos Termos',
                'Reservamo-nos o direito de modificar estes Termos de Uso a qualquer momento. As alterações entrarão em vigor imediatamente após a publicação no aplicativo. O uso continuado do aplicativo após as alterações constitui sua aceitação dos novos termos.',
              ),
              AbelySpacer.large(),
              _buildSection(
                'Contato',
                'Se você tiver dúvidas sobre estes Termos de Uso, entre em contato conosco através do email: contato@abely.com.br',
              ),
              AbelySpacer.large(),
              _buildFooter(),
              AbelySpacer.large(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIntroduction() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bem-vindo ao Abely',
          style: Get.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        AbelySpacer.small(),
        Text(
          'Estes Termos de Uso regem o uso do aplicativo Abely. Leia atentamente antes de utilizar nossos serviços.',
          style: Get.textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: title),
        AbelySpacer.small(),
        Text(
          content,
          style: Get.textTheme.bodyMedium,
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Última atualização: 14 de março de 2026',
          style: Get.textTheme.bodySmall?.copyWith(
            color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
        AbelySpacer.small(),
        Text(
          'Versão: 1.0',
          style: Get.textTheme.bodySmall?.copyWith(
            color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
      ],
    );
  }
}
