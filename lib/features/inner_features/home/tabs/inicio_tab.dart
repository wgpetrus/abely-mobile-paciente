import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/cards/aiassistantcard_widget.dart';
import 'package:abely/core/widgets/cards/appointmentcard_widget.dart';
import 'package:abely/core/widgets/cards/bannercard_widget.dart';
import 'package:abely/core/widgets/inputs/searchbar_widget.dart';
import 'package:abely/core/widgets/navigation/icongrid_widget.dart';
import 'package:abely/core/widgets/scaffold/header_widget.dart';
import 'package:abely/core/helpers/theme_controller.dart';
import 'package:abely/features/inner_features/home/tabs/inicio_controller.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';

/// Aba Início da tela principal.
class InicioTab extends StatelessWidget {
  const InicioTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<InicioController>();
    final themeController = Get.find<ThemeController>();

    return Obx(
      () {
        // Atualiza status bar após o frame ser renderizado
        WidgetsBinding.instance.addPostFrameCallback((_) {
          SystemChrome.setSystemUIOverlayStyle(
            SystemUiOverlayStyle(
              statusBarColor: themeController.isDark 
                  ? AppColors.backgroundDark 
                  : AppColors.primary,
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
            ),
          );
        });

        return Stack(
      children: [
        // Conteúdo scrollável com gradient que scrolla junto
        SafeArea(
          child: SingleChildScrollView(
            controller: controller.scroll_controller,
            physics: const ClampingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Container com gradient de altura fixa que scrolla junto
                Container(
                  height: 450, // Altura fixa do gradient - AJUSTE ESTE VALOR
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        themeController.isDark 
                            ? AppColors.backgroundDark 
                            : AppColors.primary,
                        themeController.isDark 
                            ? AppColors.backgroundDark 
                            : AppColors.backgroundNormal,
                      ],
                      stops: const [0.0, 1.0],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Espaço para o header fixo
                      SizedBox(height: 100),
                      
                      // Logo
                      Center(
                        child: SvgPicture.asset(
                          'lib/assets/images/logo/abely-logo.svg',
                          height: 60,
                          fit: BoxFit.contain,
                          colorFilter: ColorFilter.mode(
                            AppColors.neutralWhite,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      SizedBox(height: AppSpacing.lg),
                      
                      // SearchBar
                      Padding(
                        padding: EdgeInsets.all(AppSpacing.md),
                        child: AbelySearchField(
                          hint: 'Busque o que sua saúde precisa...',
                          onChanged: (value) => controller.buscar(value),
                          onSubmit: (value) => controller.realizar_busca(value),
                        ),
                      ),
                      SizedBox(height: AppSpacing.md),
                      
                      // Acesso rápido
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                        child: Text(
                          'Acesso rápido',
                          style: Get.textTheme.bodyLarge?.copyWith(
                            color: themeController.isDark
                                ? AppColors.neutralWhite
                                : AppColors.neutralLoud,
                          ),
                        ),
                      ),
                      SizedBox(height: AppSpacing.md),
                      AbelyIconGrid.navigation(
                        items: [
                          IconGridItem(
                            icon: FluentIcons.stethoscope_24_regular,
                            label: 'Médicos',
                            onTap: () => controller.navegar_para_medicos(),
                          ),
                          IconGridItem(
                            icon: FluentIcons.pill_24_regular,
                            label: 'Farmácias',
                            onTap: () => controller.navegar_para_farmacias(),
                          ),
                          IconGridItem(
                            icon: FluentIcons.building_24_regular,
                            label: 'Clínicas',
                            onTap: () => controller.navegar_para_clinicas(),
                          ),
                          IconGridItem(
                            icon: FluentIcons.heart_pulse_24_regular,
                            label: 'Minha saúde',
                            onTap: () => controller.navegar_para_minha_saude(),
                          ),
                          IconGridItem(
                            icon: FluentIcons.alert_urgent_24_regular,
                            label: 'Emergência',
                            onTap: () => controller.navegar_para_emergencia(),
                          ),
                          IconGridItem(
                            icon: FluentIcons.calendar_ltr_24_regular,
                            label: 'Agendamentos',
                            onTap: () => controller.navegar_para_agendamentos(),
                          ),
                          IconGridItem(
                            icon: FluentIcons.document_24_regular,
                            label: 'Exames',
                            onTap: () => controller.navegar_para_exames(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Restante do conteúdo com fundo normal
                Container(
                  color: themeController.isDark 
                      ? AppColors.backgroundDark 
                      : AppColors.backgroundNormal,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [       
                      // Próximos agendamentos
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Próximos agendamentos',
                              style: Get.textTheme.bodyLarge?.copyWith(
                                color: themeController.isDark
                                    ? AppColors.neutralWhite
                                    : AppColors.neutralLoud,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => controller.navegar_para_todos_agendamentos(),
                              child: Text(
                                'Ver todos',
                                style: Get.textTheme.titleMedium?.copyWith(
                                  color: Get.theme.colorScheme.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: AppSpacing.md),
                      SizedBox(
                        height: 150,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                          clipBehavior: Clip.none,
                          itemCount: 5,
                          separatorBuilder: (context, index) =>
                              SizedBox(width: AppSpacing.md),
                          itemBuilder: (context, index) {
                            // Lista de imagens mock variadas
                            final mock_images = [
                              'https://i.pravatar.cc/300?img=12',
                              'https://i.pravatar.cc/300?img=33',
                              'https://i.pravatar.cc/300?img=14',
                              'https://i.pravatar.cc/300?img=68',
                              'https://i.pravatar.cc/300?img=15',
                            ];
                            
                            return AbelyHorizontalCard.appointment(
                              doctorName: 'Dr. Alberto Sinisterra',
                              doctorSpecialty: 'Cardiologista',
                              appointmentType: 'Consulta particular',
                              doctorImageUrl: mock_images[index],
                              date: DateTime(2026, 5, 25),
                              time: '13:00',
                              onTap: () => controller.navegar_para_detalhes_agendamento(),
                              onActionTap: () => controller.navegar_para_detalhes_agendamento(),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: AppSpacing.lg),
                      
                      // Banner promocional
                      AbelyBannerCard(
                        title: 'Explore todos os nossos tratamentos',
                        subtitle: 'Serviços de qualidade para seu bem-estar',
                        buttonText: 'Ver tratamentos',
                        onTap: () => controller.navegar_para_tratamentos(),
                      ),
                      SizedBox(height: AppSpacing.lg),
                      
                      // Assistente de IA
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Assistente de IA',
                              style: Get.textTheme.bodyLarge?.copyWith(
                                color: themeController.isDark
                                    ? AppColors.neutralWhite
                                    : AppColors.neutralLoud,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => controller.navegar_para_todos_chats(),
                              child: Text(
                                'Ver tudo',
                                style: Get.textTheme.titleMedium?.copyWith(
                                  color: Get.theme.colorScheme.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: AppSpacing.md),
                      AbelyAIAssistantCard(
                        date: DateTime(2026, 3, 15),
                        category: 'Saúde',
                        question: 'Como posso melhorar minha qualidade de sono?',
                        messageCount: 3,
                        onTap: () => controller.navegar_para_assistente_ia(),
                        onSendMessage: () => controller.enviar_nova_mensagem(),
                      ),
                      SizedBox(height: AppSpacing.lg),
                      
                      // Médicos disponíveis
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Médicos disponíveis',
                              style: Get.textTheme.bodyLarge?.copyWith(
                                color: themeController.isDark
                                    ? AppColors.neutralWhite
                                    : AppColors.neutralLoud,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => controller.navegar_para_todos_medicos(),
                              child: Text(
                                'Ver todos',
                                style: Get.textTheme.titleMedium?.copyWith(
                                  color: Get.theme.colorScheme.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: AppSpacing.md),
                      Obx(
                        () => AbelyIconGrid.filter(
                          items: [
                            IconGridItem(
                              icon: FluentIcons.person_24_regular,
                              label: 'Geral',
                            ),
                            IconGridItem(
                              icon: FluentIcons.heart_24_regular,
                              label: 'Cardiologista',
                            ),
                            IconGridItem(
                              icon: FluentIcons.teddy_24_regular,
                              label: 'Pediatra',
                            ),
                            IconGridItem(
                              icon: FluentIcons.dentist_24_regular,
                              label: 'Dentista',
                            ),
                            IconGridItem(
                              icon: FluentIcons.brain_circuit_24_regular,
                              label: 'Neurologista',
                            ),
                            IconGridItem(
                              icon: FluentIcons.eye_24_regular,
                              label: 'Oftalmologista',
                            ),
                            IconGridItem(
                              icon: FluentIcons.accessibility_24_regular,
                              label: 'Ortopedista',
                            ),
                            IconGridItem(
                              icon: FluentIcons.person_heart_24_regular,
                              label: 'Dermatologista',
                            ),
                          ],
                          selectedIndex: controller.especialidade_selecionada.value,
                          onSelected: (index) => controller.filtrar_por_especialidade(index),
                        ),
                      ),
                      SizedBox(height: AppSpacing.lg),
                      
                      // TODO: Conectar lista de médicos com filtro de especialidades acima
                      // Quando especialidade for selecionada, filtrar médicos por especialidade
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                        itemCount: 5,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: AppSpacing.md),
                        itemBuilder: (context, index) {
                          // Lista de imagens mock variadas para médicos
                          final mock_doctor_images = [
                            'https://i.pravatar.cc/300?img=59',
                            'https://i.pravatar.cc/300?img=17',
                            'https://i.pravatar.cc/300?img=32',
                            'https://i.pravatar.cc/300?img=51',
                            'https://i.pravatar.cc/300?img=60',
                          ];
                          
                          return AbelyHorizontalCard.doctor(
                            doctorName: 'Dr. Saif Ababon',
                            doctorSpecialty: 'Cardiologista',
                            experience: '5 anos de experiência',
                            location: 'Av. Robson..., Junco, Sobral - CE',
                            doctorImageUrl: mock_doctor_images[index],
                            onTap: () => controller.navegar_para_perfil_medico('medico-$index'),
                            onActionTap: () => controller.navegar_para_perfil_medico('medico-$index'),
                          );
                        },
                      ),
                      SizedBox(height: AppSpacing.lg),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        
        // Header com efeito de vidro fosco que aparece no scroll
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Obx(
            () => ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 10.0 * controller.header_opacity.value,
                  sigmaY: 10.0 * controller.header_opacity.value,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: (themeController.isDark 
                        ? AppColors.backgroundDark 
                        : Get.theme.colorScheme.primary)
                        .withOpacity(0.8 * controller.header_opacity.value),
                  ),
                  child: AbelyHeader(
                    userName: 'Romildo Moura',
                    userLocation: 'Coreaú-CE',
                    avatarUrl: null,
                    onCalendarTap: () => controller.navegar_para_calendario(),
                    onNotificationTap: () => controller.navegar_para_notificacoes(),
                    calendarBadgeCount: 2,
                    notificationBadgeCount: 5,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
      },
    );
  }
}
