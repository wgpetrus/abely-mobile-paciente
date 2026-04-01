import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/inputs/textfield_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/buttons/socialbutton_widget.dart';
import 'package:abely/core/widgets/navigation/switchmode_widget.dart';
import 'package:abely/core/widgets/linktext_widget.dart';
import 'package:abely/core/widgets/dialogs/bottomsheet_widget.dart';
import 'package:abely/core/helpers/validations_helper.dart';
import 'login_controller.dart';

/// Tela de login/signup do aplicativo.
///
/// Permite alternar entre modo Login e SignUp através de um switch.
class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return Scaffold(
      body: Obx(() {
        if (controller.carregando.value) {
          return AbelyLoading.fullScreen();
        }

        return CustomScrollView(
          slivers: [
            // header com logo (colapsa ao fazer scroll)
            SliverAppBar(
              expandedHeight: 150,
              floating: false,
              pinned: false,
              backgroundColor: AppColors.primary,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(AppRadius.large),
                      bottomRight: Radius.circular(AppRadius.large),
                    ),
                  ),
                  child: SafeArea(
                    bottom: false,
                    child: Center(
                      child: SvgPicture.asset(
                        'lib/assets/images/logo/abely-logo.svg',
                        width: 65,
                        height: 65,
                        colorFilter: const ColorFilter.mode(
                          AppColors.neutralWhite,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(AppRadius.large),
                  bottomRight: Radius.circular(AppRadius.large),
                ),
              ),
            ),
            
            // conteúdo scrollável
            SliverToBoxAdapter(
              child: Column(
                children: [
                  SizedBox(height: AppSpacing.lg),
                  
                  // switch mode (fixo, não colapsa)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                    child: Obx(() => AbelySwitchMode(
                      options: const ['Entrar', 'Cadastrar-se'],
                      selectedIndex: controller.modo_atual.value,
                      onChanged: (index) => controller.alternar_modo(index),
                    )),
                  ),
                  
                  SizedBox(height: AppSpacing.lg),
                  
                  // formulário
                  Padding(
                    padding: EdgeInsets.all(AppSpacing.lg),
                    child: Form(
                      key: controller.form_key,
                      child: controller.modo_atual.value == 0
                          ? _buildLoginForm(controller)
                          : _buildSignupForm(controller),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  /// Formulário de Login
  Widget _buildLoginForm(LoginController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Entre na sua conta',
          style: Get.textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
        
        SizedBox(height: AppSpacing.sm),
        
        Text(
          'Leve sua saúde a outro nível - Faça login para continuar',
          style: Get.textTheme.bodyLarge?.copyWith(
            color: AppColors.neutralMuted,
          ),
          textAlign: TextAlign.center,
        ),
        
        SizedBox(height: AppSpacing.xl),
        
        AbelyTextField.email(
          label: 'Email',
          hint: 'Digite seu email',
          controller: controller.email_login_controller,
          validator: ValidationsHelper.email,
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        AbelyButton.primary(
          text: 'Enviar código de login',
          onPressed: () => controller.ao_submeter_login(),
          fullWidth: true,
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        Row(
          children: [
            Expanded(child: Divider(color: AppColors.borderLine)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Text(
                'Ou',
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: AppColors.neutralMuted,
                ),
              ),
            ),
            Expanded(child: Divider(color: AppColors.borderLine)),
          ],
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        AbelySocialButton.google(
          onPressed: () => controller.login_com_google(),
        ),
        
        SizedBox(height: AppSpacing.md),
        
        AbelySocialButton.apple(
          onPressed: () => controller.login_com_apple(),
        ),
        
        SizedBox(height: AppSpacing.md),
        
        AbelySocialButton.instagram(
          onPressed: () => controller.login_com_instagram(),
        ),
        
        // Botão de modo desenvolvedor (apenas se DEV_MODE=true)
        if (controller.modo_desenvolvimento) ...[
          SizedBox(height: AppSpacing.lg),
          
          AbelyButton.secondary(
            text: '🚀 Entrar como Desenvolvedor',
            onPressed: () => controller.entrar_modo_desenvolvedor(),
            fullWidth: true,
          ),
        ],
        
        SizedBox(height: AppSpacing.lg),
        
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Ainda não possui uma conta? ',
              style: Get.textTheme.bodyMedium?.copyWith(
                color: AppColors.neutralMuted,
              ),
            ),
            AbelyLinkText(
              text: 'Cadastre-se',
              onTap: () => controller.alternar_modo(1),
            ),
          ],
        ),
      ],
    );
  }

  /// Formulário de SignUp
  Widget _buildSignupForm(LoginController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Crie na sua conta',
          style: Get.textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
        
        SizedBox(height: AppSpacing.sm),
        
        Text(
          'Crie sua conta para ter acesso a todos os benefícios de fazer parte do Abely',
          style: Get.textTheme.bodyLarge?.copyWith(
            color: AppColors.neutralMuted,
          ),
          textAlign: TextAlign.center,
        ),
        
        SizedBox(height: AppSpacing.xl),
        
        AbelyTextField(
          label: 'Nome completo',
          hint: 'Digite seu nome completo',
          controller: controller.nome_completo_controller,
          validator: ValidationsHelper.required('Nome completo é obrigatório'),
        ),
        
        SizedBox(height: AppSpacing.md),
        
        AbelyTextField.email(
          label: 'Endereço de email',
          hint: 'Digite seu email',
          controller: controller.email_signup_controller,
          validator: ValidationsHelper.email,
        ),
        
        SizedBox(height: AppSpacing.md),
        
        AbelyTextField.phone(
          label: 'Número de telefone',
          hint: '(12) 34567-8901',
          controller: controller.telefone_controller,
          validator: ValidationsHelper.required('Telefone é obrigatório'),
        ),
        
        SizedBox(height: AppSpacing.md),
        
        Builder(
          builder: (context) => GestureDetector(
            onTap: () => _selecionarDataNascimento(context, controller),
            child: AbsorbPointer(
              child: AbelyTextField.date(
                label: 'Data de nascimento',
                hint: 'Selecione sua data de nascimento',
                controller: controller.data_nascimento_controller,
                validator: ValidationsHelper.required('Data de nascimento é obrigatória'),
              ),
            ),
          ),
        ),
        
        SizedBox(height: AppSpacing.md),
        
        AbelyTextField(
          label: 'Endereço',
          hint: 'Digite seu endereço',
          controller: controller.endereco_controller,
          validator: ValidationsHelper.required('Endereço é obrigatório'),
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        AbelyButton.primary(
          text: 'Cadastrar-se',
          onPressed: () => controller.ao_submeter_signup(),
          fullWidth: true,
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        Row(
          children: [
            Expanded(child: Divider(color: AppColors.borderLine)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Text(
                'Ou',
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: AppColors.neutralMuted,
                ),
              ),
            ),
            Expanded(child: Divider(color: AppColors.borderLine)),
          ],
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        AbelySocialButton.google(
          onPressed: () => controller.login_com_google(),
        ),
        
        SizedBox(height: AppSpacing.md),
        
        AbelySocialButton.apple(
          onPressed: () => controller.login_com_apple(),
        ),
        
        SizedBox(height: AppSpacing.md),
        
        AbelySocialButton.instagram(
          onPressed: () => controller.login_com_instagram(),
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Já possui uma conta? ',
              style: Get.textTheme.bodyMedium?.copyWith(
                color: AppColors.neutralMuted,
              ),
            ),
            AbelyLinkText(
              text: 'Fazer Login',
              onTap: () => controller.alternar_modo(0),
            ),
          ],
        ),
      ],
    );
  }

  /// Abre bottom sheet para seleção de data de nascimento
  Future<void> _selecionarDataNascimento(
    BuildContext context,
    LoginController controller,
  ) async {
    final dataAtual = DateTime.now();
    final data_inicial = controller.data_nascimento_controller.text.isNotEmpty
        ? DateFormat('dd/MM/yyyy').parse(controller.data_nascimento_controller.text)
        : DateTime(dataAtual.year - 25, dataAtual.month, dataAtual.day);

    DateTime? dataSelecionada = data_inicial;

    await AbelyBottomSheet.simple(
      context: context,
      title: 'Selecione sua data de nascimento',
      height: 400,
      child: Column(
        children: [
          Expanded(
            child: CalendarDatePicker(
              initialDate: data_inicial,
              firstDate: DateTime(1900),
              lastDate: dataAtual,
              onDateChanged: (data) {
                dataSelecionada = data;
              },
            ),
          ),
          SizedBox(height: AppSpacing.md),
          AbelyButton.primary(
            text: 'Confirmar',
            onPressed: () {
              if (dataSelecionada != null) {
                controller.data_nascimento_controller.text =
                    DateFormat('dd/MM/yyyy').format(dataSelecionada!);
              }
              Navigator.of(context).pop();
            },
            fullWidth: true,
          ),
        ],
      ),
    );
  }
}
