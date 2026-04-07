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
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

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
        if (controller.is_loading.value) {
          return AbelyLoading.fullScreen();
        }

        return CustomScrollView(
          slivers: [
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
            
            SliverToBoxAdapter(
              child: Column(
                children: [
                  AbelySpacer.large(),
                  
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                    child: Obx(() => AbelySwitchMode(
                      options: const ['Entrar', 'Cadastrar-se'],
                      selectedIndex: controller.current_mode.value,
                      onChanged: (index) => controller.onModeChange(index),
                    )),
                  ),
                  
                  AbelySpacer.large(),
                  
                  Padding(
                    padding: EdgeInsets.all(AppSpacing.lg),
                    child: Form(
                      key: controller.formkey,
                      child: controller.current_mode.value == 0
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
        
        AbelySpacer.small(),
        
        Text(
          'Leve sua saúde a outro nível - Faça login para continuar',
          style: Get.textTheme.bodyLarge?.copyWith(
            color: AppColors.neutralMuted,
          ),
          textAlign: TextAlign.center,
        ),
        
        AbelySpacer.xlarge(),
        
        AbelyTextField.email(
          label: 'Email',
          hint: 'Digite seu email',
          controller: controller.emaillogin_controller,
          validator: ValidationsHelper.email,
        ),
        
        AbelySpacer.large(),
        
        AbelyButton.primary(
          text: 'Enviar código de login',
          onPressed: () => controller.submeterLogin(),
          fullWidth: true,
        ),
        
        AbelySpacer.large(),
        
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
        
        AbelySpacer.large(),
        
        AbelySocialButton.google(
          onPressed: () => controller.loginComGoogle(),
        ),
        
        AbelySpacer.medium(),
        
        AbelySocialButton.apple(
          onPressed: () => controller.loginComApple(),
        ),
        
        AbelySpacer.medium(),
        
        AbelySocialButton.instagram(
          onPressed: () => controller.loginComInstagram(),
        ),
        
        // Botão de modo desenvolvedor (apenas se DEV_MODE=true)
        if (controller.is_dev_mode) ...[
          AbelySpacer.large(),
          
          AbelyButton.secondary(
            text: '🚀 Entrar como Desenvolvedor',
            onPressed: () => controller.entrarModoDesenvolvedor(),
            fullWidth: true,
          ),
        ],
        
        AbelySpacer.large(),
        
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
              onTap: () => controller.onModeChange(1),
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
        
        AbelySpacer.small(),
        
        Text(
          'Crie sua conta para ter acesso a todos os benefícios de fazer parte do Abely',
          style: Get.textTheme.bodyLarge?.copyWith(
            color: AppColors.neutralMuted,
          ),
          textAlign: TextAlign.center,
        ),
        
        AbelySpacer.xlarge(),
        
        AbelyTextField(
          label: 'Nome completo',
          hint: 'Digite seu nome completo',
          controller: controller.nomecompleto_controller,
          validator: ValidationsHelper.required('Nome completo é obrigatório'),
        ),
        
        AbelySpacer.medium(),
        
        AbelyTextField.email(
          label: 'Endereço de email',
          hint: 'Digite seu email',
          controller: controller.emailsignup_controller,
          validator: ValidationsHelper.email,
        ),
        
        AbelySpacer.medium(),
        
        AbelyTextField.phone(
          label: 'Número de telefone',
          hint: '(12) 34567-8901',
          controller: controller.telefone_controller,
          validator: ValidationsHelper.required('Telefone é obrigatório'),
        ),
        
        AbelySpacer.medium(),
        
        Builder(
          builder: (context) => GestureDetector(
            onTap: () => _selecionarDataNascimento(context, controller),
            child: AbsorbPointer(
              child: AbelyTextField.date(
                label: 'Data de nascimento',
                hint: 'Selecione sua data de nascimento',
                controller: controller.datanascimento_controller,
                validator: ValidationsHelper.required('Data de nascimento é obrigatória'),
              ),
            ),
          ),
        ),
        
        AbelySpacer.medium(),
        
        AbelyTextField(
          label: 'Endereço',
          hint: 'Digite seu endereço',
          controller: controller.endereco_controller,
          validator: ValidationsHelper.required('Endereço é obrigatório'),
        ),
        
        AbelySpacer.large(),
        
        AbelyButton.primary(
          text: 'Cadastrar-se',
          onPressed: () => controller.submeterSignup(),
          fullWidth: true,
        ),
        
        AbelySpacer.large(),
        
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
        
        AbelySpacer.large(),
        
        AbelySocialButton.google(
          onPressed: () => controller.loginComGoogle(),
        ),
        
        AbelySpacer.medium(),
        
        AbelySocialButton.apple(
          onPressed: () => controller.loginComApple(),
        ),
        
        AbelySpacer.medium(),
        
        AbelySocialButton.instagram(
          onPressed: () => controller.loginComInstagram(),
        ),
        
        AbelySpacer.large(),
        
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
              onTap: () => controller.onModeChange(0),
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
    final datainicial = controller.datanascimento_controller.text.isNotEmpty
        ? DateFormat('dd/MM/yyyy').parse(controller.datanascimento_controller.text)
        : DateTime(dataAtual.year - 25, dataAtual.month, dataAtual.day);

    DateTime? dataSelecionada = datainicial;

    await AbelyBottomSheet.simple(
      context: context,
      title: 'Selecione sua data de nascimento',
      height: 400,
      child: Column(
        children: [
          Expanded(
            child: CalendarDatePicker(
              initialDate: datainicial,
              firstDate: DateTime(1900),
              lastDate: dataAtual,
              onDateChanged: (data) {
                dataSelecionada = data;
              },
            ),
          ),
          AbelySpacer.medium(),
          AbelyButton.primary(
            text: 'Confirmar',
            onPressed: () {
              if (dataSelecionada != null) {
                controller.datanascimento_controller.text =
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
