import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/features/inner_features/perfil/edit/editprofile_controller.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/inputs/textfield_widget.dart';
import 'package:abely/core/widgets/inputs/dropdown_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';

/// Página de edição de informações pessoais do perfil.
///
/// Permite editar dados pessoais e endereço do usuário.
class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EditProfileController>();
    
    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Editar Perfil',
        showBackButton: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AbelyTitle(
                  text: 'Informações Pessoais',
                  subtitle: 'Atualize seus dados',
                ),
                
                AbelySpacer.large(),
                
                // Dados pessoais
                AbelyTextField(
                  label: 'Nome completo',
                  controller: controller.nomeCompletoController,
                  validator: controller.validarCampoObrigatorio,
                  isRequired: true,
                ),
                
                AbelySpacer.medium(),
                
                AbelyTextField.cpf(
                  label: 'CPF',
                  controller: controller.cpfController,
                  validator: controller.validarCpf,
                ),
                
                AbelySpacer.medium(),
                
                AbelyTextField.date(
                  label: 'Data de nascimento',
                  controller: controller.dataNascimentoController,
                  validator: controller.validarData,
                ),
                
                AbelySpacer.medium(),
                
                AbelyTextField.phone(
                  label: 'Telefone',
                  controller: controller.telefoneController,
                  validator: controller.validarTelefone,
                ),
                
                AbelySpacer.medium(),
                
                Obx(() => AbelyDropdown<String>(
                  label: 'Gênero',
                  isRequired: true,
                  items: const [
                    DropdownMenuItem(
                      value: 'Masculino',
                      child: Text('Masculino'),
                    ),
                    DropdownMenuItem(
                      value: 'Feminino',
                      child: Text('Feminino'),
                    ),
                    DropdownMenuItem(
                      value: 'Outro',
                      child: Text('Outro'),
                    ),
                    DropdownMenuItem(
                      value: 'Prefiro não informar',
                      child: Text('Prefiro não informar'),
                    ),
                  ],
                  value: controller.generoSelecionado.value,
                  onChanged: (valor) => controller.generoSelecionado.value = valor,
                  validator: (valor) {
                    if (valor == null) {
                      return 'Selecione o gênero';
                    }
                    return null;
                  },
                )),
                
                AbelySpacer.xlarge(),
                
                // Endereço
                const AbelyTitle(
                  text: 'Endereço',
                ),
                
                AbelySpacer.large(),
                
                AbelyTextField.cep(
                  label: 'CEP',
                  controller: controller.cepController,
                  validator: controller.validarCep,
                ),
                
                AbelySpacer.medium(),
                
                AbelyTextField(
                  label: 'Rua',
                  controller: controller.ruaController,
                  validator: controller.validarCampoObrigatorio,
                  isRequired: true,
                ),
                
                AbelySpacer.medium(),
                
                AbelyTextField(
                  label: 'Bairro',
                  controller: controller.bairroController,
                  validator: controller.validarCampoObrigatorio,
                  isRequired: true,
                ),
                
                AbelySpacer.medium(),
                
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: AbelyTextField(
                        label: 'Número',
                        controller: controller.numeroController,
                        validator: controller.validarCampoObrigatorio,
                        isRequired: true,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 3,
                      child: AbelyTextField(
                        label: 'Complemento',
                        controller: controller.complementoController,
                      ),
                    ),
                  ],
                ),
                
                AbelySpacer.medium(),
                
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: AbelyTextField(
                        label: 'UF',
                        controller: controller.ufController,
                        validator: controller.validarCampoObrigatorio,
                        isRequired: true,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 3,
                      child: AbelyTextField(
                        label: 'Cidade',
                        controller: controller.cidadeController,
                        validator: controller.validarCampoObrigatorio,
                        isRequired: true,
                      ),
                    ),
                  ],
                ),
                
                AbelySpacer.xlarge(),
                
                // Botão de salvar
                Obx(() => AbelyButton.primary(
                  text: 'Salvar',
                  onPressed: controller.carregando.value
                      ? null
                      : controller.salvarInformacoesPessoais,
                  isLoading: controller.carregando.value,
                  fullWidth: true,
                )),
                
                AbelySpacer.large(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
