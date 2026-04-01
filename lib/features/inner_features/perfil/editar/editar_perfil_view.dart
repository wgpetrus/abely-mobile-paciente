import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/features/inner_features/perfil/editar/editar_perfil_controller.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/inputs/textfield_widget.dart';
import 'package:abely/core/widgets/inputs/dropdown_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';

/// Página de edição de informações pessoais do perfil.
///
/// Permite editar dados pessoais e endereço do usuário.
class EditarPerfilView extends StatelessWidget {
  const EditarPerfilView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EditarPerfilController>();
    
    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Editar Perfil',
        showBackButton: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Form(
            key: controller.form_key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AbelyTitle(
                  text: 'Informações Pessoais',
                  subtitle: 'Atualize seus dados',
                ),
                
                AbelySpacer.large(),
                
                // Dados pessoais
                AbelyTextField(
                  label: 'Nome completo',
                  controller: controller.nome_completo_controller,
                  validator: controller.validar_campo_obrigatorio,
                  isRequired: true,
                ),
                
                AbelySpacer.medium(),
                
                AbelyTextField.cpf(
                  label: 'CPF',
                  controller: controller.cpf_controller,
                  validator: controller.validar_cpf,
                ),
                
                AbelySpacer.medium(),
                
                AbelyTextField.date(
                  label: 'Data de nascimento',
                  controller: controller.data_nascimento_controller,
                  validator: controller.validar_data,
                ),
                
                AbelySpacer.medium(),
                
                AbelyTextField.phone(
                  label: 'Telefone',
                  controller: controller.telefone_controller,
                  validator: controller.validar_telefone,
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
                  value: controller.genero_selecionado.value,
                  onChanged: (valor) => controller.genero_selecionado.value = valor,
                  validator: (valor) {
                    if (valor == null) {
                      return 'Selecione o gênero';
                    }
                    return null;
                  },
                )),
                
                AbelySpacer.xlarge(),
                
                // Endereço
                AbelyTitle(
                  text: 'Endereço',
                ),
                
                AbelySpacer.large(),
                
                AbelyTextField.cep(
                  label: 'CEP',
                  controller: controller.cep_controller,
                  validator: controller.validar_cep,
                ),
                
                AbelySpacer.medium(),
                
                AbelyTextField(
                  label: 'Rua',
                  controller: controller.rua_controller,
                  validator: controller.validar_campo_obrigatorio,
                  isRequired: true,
                ),
                
                AbelySpacer.medium(),
                
                AbelyTextField(
                  label: 'Bairro',
                  controller: controller.bairro_controller,
                  validator: controller.validar_campo_obrigatorio,
                  isRequired: true,
                ),
                
                AbelySpacer.medium(),
                
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: AbelyTextField(
                        label: 'Número',
                        controller: controller.numero_controller,
                        validator: controller.validar_campo_obrigatorio,
                        isRequired: true,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    AbelySpacer.horizontalMedium(),
                    Expanded(
                      flex: 3,
                      child: AbelyTextField(
                        label: 'Complemento',
                        controller: controller.complemento_controller,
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
                        controller: controller.uf_controller,
                        validator: controller.validar_campo_obrigatorio,
                        isRequired: true,
                      ),
                    ),
                    AbelySpacer.horizontalMedium(),
                    Expanded(
                      flex: 3,
                      child: AbelyTextField(
                        label: 'Cidade',
                        controller: controller.cidade_controller,
                        validator: controller.validar_campo_obrigatorio,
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
                      : controller.salvar_informacoes_pessoais,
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
