import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/features/inner_features/perfil/edit/editprofile_controller.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/progress_widget.dart';
import 'package:abely/core/widgets/inputs/checkbox_widget.dart';
import 'package:abely/core/widgets/inputs/radio_widget.dart';
import 'package:abely/core/widgets/inputs/textfield_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';

/// Página de edição de anamnese do perfil.
///
/// Apresenta 6 perguntas de saúde em formato PageView.
class EditAnamnesisView extends StatelessWidget {
  const EditAnamnesisView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EditProfileController>();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar Anamnese'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (controller.paginaAtualAnamnese.value > 0) {
              controller.voltarPergunta();
            } else {
              Get.back();
            }
          },
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            Padding(
              padding: const EdgeInsets.all(12),
              child: Obx(() => AbelyProgressIndicator(
                currentStep: controller.paginaAtualAnamnese.value + 1,
                totalSteps: 6,
              )),
            ),
            
            // PageView com as perguntas
            Expanded(
              child: PageView(
                controller: controller.pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildPergunta1(),
                  _buildPergunta2(),
                  _buildPergunta3(),
                  _buildPergunta4(),
                  _buildPergunta5(),
                  _buildPergunta6(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  /// Pergunta 1: Alergias (múltipla escolha).
  Widget _buildPergunta1() {
    final controller = Get.find<EditProfileController>();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AbelyTitle(
            text: 'Você possui alguma alergia?',
            subtitle: 'Selecione todas que se aplicam',
          ),
          
          AbelySpacer.large(),
          
          Obx(() => AbelyCheckbox(
            label: 'Medicamentos',
            value: controller.alergiaMedicamentos.value,
            onChanged: (valor) => controller.alergiaMedicamentos.value = valor ?? false,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyCheckbox(
            label: 'Alimentos',
            value: controller.alergiaAlimentos.value,
            onChanged: (valor) => controller.alergiaAlimentos.value = valor ?? false,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyCheckbox(
            label: 'Poeira/Ácaros',
            value: controller.alergiaPoeira.value,
            onChanged: (valor) => controller.alergiaPoeira.value = valor ?? false,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyCheckbox(
            label: 'Látex',
            value: controller.alergiaLatex.value,
            onChanged: (valor) => controller.alergiaLatex.value = valor ?? false,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyCheckbox(
            label: 'Outros',
            value: controller.alergiaOutros.value,
            onChanged: (valor) => controller.alergiaOutros.value = valor ?? false,
          )),
          
          Obx(() => controller.alergiaOutros.value
              ? Column(
                  children: [
                    AbelySpacer.small(),
                    AbelyTextField(
                      label: 'Especifique',
                      controller: controller.alergiaOutrosTextoController,
                      maxLines: 2,
                    ),
                  ],
                )
              : const SizedBox.shrink()),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyCheckbox(
            label: 'Não possuo alergias',
            value: controller.semAlergias.value,
            onChanged: (valor) => controller.semAlergias.value = valor ?? false,
          )),
          
          AbelySpacer.xlarge(),
          
          Obx(() => AbelyButton.primary(
            text: 'Continuar',
            onPressed: controller.carregando.value ? null : controller.proximaPergunta,
            fullWidth: true,
          )),
          
          AbelySpacer.large(),
        ],
      ),
    );
  }
  
  /// Pergunta 2: Uso de medicamentos (sim/não + texto).
  Widget _buildPergunta2() {
    final controller = Get.find<EditProfileController>();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AbelyTitle(
            text: 'Faz uso contínuo de algum medicamento?',
          ),
          
          AbelySpacer.large(),
          
          Obx(() => AbelyRadio<String>(
            label: 'Sim',
            value: 'sim',
            groupValue: controller.usaMedicamento.value,
            onChanged: (valor) => controller.usaMedicamento.value = valor,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyRadio<String>(
            label: 'Não',
            value: 'nao',
            groupValue: controller.usaMedicamento.value,
            onChanged: (valor) => controller.usaMedicamento.value = valor,
          )),
          
          Obx(() => controller.usaMedicamento.value == 'sim'
              ? Column(
                  children: [
                    AbelySpacer.medium(),
                    AbelyTextField(
                      label: 'Quais medicamentos?',
                      hint: 'Liste os medicamentos que você usa',
                      controller: controller.medicamentosTextoController,
                      maxLines: 3,
                    ),
                  ],
                )
              : const SizedBox.shrink()),
          
          AbelySpacer.xlarge(),
          
          Obx(() => AbelyButton.primary(
            text: 'Continuar',
            onPressed: controller.carregando.value ? null : controller.proximaPergunta,
            fullWidth: true,
          )),
          
          AbelySpacer.large(),
        ],
      ),
    );
  }
  
  /// Pergunta 3: Condições crônicas (múltipla escolha).
  Widget _buildPergunta3() {
    final controller = Get.find<EditProfileController>();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AbelyTitle(
            text: 'Possui alguma condição crônica?',
            subtitle: 'Selecione todas que se aplicam',
          ),
          
          AbelySpacer.large(),
          
          Obx(() => AbelyCheckbox(
            label: 'Diabetes',
            value: controller.condicaoDiabetes.value,
            onChanged: (valor) => controller.condicaoDiabetes.value = valor ?? false,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyCheckbox(
            label: 'Hipertensão',
            value: controller.condicaoHipertensao.value,
            onChanged: (valor) => controller.condicaoHipertensao.value = valor ?? false,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyCheckbox(
            label: 'Asma',
            value: controller.condicaoAsma.value,
            onChanged: (valor) => controller.condicaoAsma.value = valor ?? false,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyCheckbox(
            label: 'Problemas cardíacos',
            value: controller.condicaoCardiaco.value,
            onChanged: (valor) => controller.condicaoCardiaco.value = valor ?? false,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyCheckbox(
            label: 'Outros',
            value: controller.condicaoOutros.value,
            onChanged: (valor) => controller.condicaoOutros.value = valor ?? false,
          )),
          
          Obx(() => controller.condicaoOutros.value
              ? Column(
                  children: [
                    AbelySpacer.small(),
                    AbelyTextField(
                      label: 'Especifique',
                      controller: controller.condicaoOutrosTextoController,
                      maxLines: 2,
                    ),
                  ],
                )
              : const SizedBox.shrink()),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyCheckbox(
            label: 'Não possuo condições crônicas',
            value: controller.semCondicoes.value,
            onChanged: (valor) => controller.semCondicoes.value = valor ?? false,
          )),
          
          AbelySpacer.xlarge(),
          
          Obx(() => AbelyButton.primary(
            text: 'Continuar',
            onPressed: controller.carregando.value ? null : controller.proximaPergunta,
            fullWidth: true,
          )),
          
          AbelySpacer.large(),
        ],
      ),
    );
  }
  
  /// Pergunta 4: Cirurgias (sim/não + texto).
  Widget _buildPergunta4() {
    final controller = Get.find<EditProfileController>();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AbelyTitle(
            text: 'Já realizou alguma cirurgia?',
          ),
          
          AbelySpacer.large(),
          
          Obx(() => AbelyRadio<String>(
            label: 'Sim',
            value: 'sim',
            groupValue: controller.realizouCirurgia.value,
            onChanged: (valor) => controller.realizouCirurgia.value = valor,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyRadio<String>(
            label: 'Não',
            value: 'nao',
            groupValue: controller.realizouCirurgia.value,
            onChanged: (valor) => controller.realizouCirurgia.value = valor,
          )),
          
          Obx(() => controller.realizouCirurgia.value == 'sim'
              ? Column(
                  children: [
                    AbelySpacer.medium(),
                    AbelyTextField(
                      label: 'Quais cirurgias?',
                      hint: 'Descreva as cirurgias realizadas',
                      controller: controller.cirurgiasTextoController,
                      maxLines: 3,
                    ),
                  ],
                )
              : const SizedBox.shrink()),
          
          AbelySpacer.xlarge(),
          
          Obx(() => AbelyButton.primary(
            text: 'Continuar',
            onPressed: controller.carregando.value ? null : controller.proximaPergunta,
            fullWidth: true,
          )),
          
          AbelySpacer.large(),
        ],
      ),
    );
  }
  
  /// Pergunta 5: Atividade física (escolha única).
  Widget _buildPergunta5() {
    final controller = Get.find<EditProfileController>();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AbelyTitle(
            text: 'Pratica atividade física regularmente?',
          ),
          
          AbelySpacer.large(),
          
          Obx(() => AbelyRadio<String>(
            label: 'Sim, regularmente (3x ou mais por semana)',
            value: 'sim',
            groupValue: controller.praticaAtividade.value,
            onChanged: (valor) => controller.praticaAtividade.value = valor,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyRadio<String>(
            label: 'Às vezes (1-2x por semana)',
            value: 'as_vezes',
            groupValue: controller.praticaAtividade.value,
            onChanged: (valor) => controller.praticaAtividade.value = valor,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyRadio<String>(
            label: 'Não',
            value: 'nao',
            groupValue: controller.praticaAtividade.value,
            onChanged: (valor) => controller.praticaAtividade.value = valor,
          )),
          
          AbelySpacer.xlarge(),
          
          Obx(() => AbelyButton.primary(
            text: 'Continuar',
            onPressed: controller.carregando.value ? null : controller.proximaPergunta,
            fullWidth: true,
          )),
          
          AbelySpacer.large(),
        ],
      ),
    );
  }
  
  /// Pergunta 6: Saúde mental (escala).
  Widget _buildPergunta6() {
    final controller = Get.find<EditProfileController>();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AbelyTitle(
            text: 'Como você avalia sua saúde mental?',
          ),
          
          AbelySpacer.large(),
          
          Obx(() => AbelyRadio<String>(
            label: 'Excelente',
            value: 'excelente',
            groupValue: controller.saudeMental.value,
            onChanged: (valor) => controller.saudeMental.value = valor,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyRadio<String>(
            label: 'Boa',
            value: 'boa',
            groupValue: controller.saudeMental.value,
            onChanged: (valor) => controller.saudeMental.value = valor,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyRadio<String>(
            label: 'Regular',
            value: 'regular',
            groupValue: controller.saudeMental.value,
            onChanged: (valor) => controller.saudeMental.value = valor,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyRadio<String>(
            label: 'Ruim',
            value: 'ruim',
            groupValue: controller.saudeMental.value,
            onChanged: (valor) => controller.saudeMental.value = valor,
          )),
          
          AbelySpacer.small(),
          
          Obx(() => AbelyRadio<String>(
            label: 'Muito ruim',
            value: 'muito_ruim',
            groupValue: controller.saudeMental.value,
            onChanged: (valor) => controller.saudeMental.value = valor,
          )),
          
          AbelySpacer.xlarge(),
          
          Obx(() => AbelyButton.primary(
            text: 'Salvar',
            onPressed: controller.carregando.value ? null : controller.salvarAnamnese,
            isLoading: controller.carregando.value,
            fullWidth: true,
          )),
          
          AbelySpacer.large(),
        ],
      ),
    );
  }
}
