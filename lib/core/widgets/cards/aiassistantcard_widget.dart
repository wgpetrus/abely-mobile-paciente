import 'package:abely/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Card do assistente de IA com efeito de empilhamento.
///
/// IMPORTANTE: Título "Assistente de IA" + "Ver tudo" devem ser adicionados na Home.
class AbelyAIAssistantCard extends StatelessWidget {
  final DateTime date;
  final String category;
  final String question;
  final String? avatarUrl;
  final int messageCount;
  final VoidCallback? onTap;
  final VoidCallback? onSendMessage;

  const AbelyAIAssistantCard({
    super.key,
    required this.date,
    required this.category,
    required this.question,
    this.avatarUrl,
    required this.messageCount,
    this.onTap,
    this.onSendMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        children: [
          // Cards empilhados
          _buildStackedCards(),
          AbelySpacer.medium(),
          
          // Botão "Enviar nova mensagem"
          _buildSendButton(),
        ],
      ),
    );
  }

  Widget _buildStackedCards() {
    return SizedBox(
      height: 200, // Aumentado para acomodar o empilhamento maior
      child: Stack(
        children: [
          // Card de fundo (terceiro) - bem mais visível
          Positioned(
            left: 24,
            right: 24,
            bottom: 0,
            child: Container(
              height: 175,
              decoration: BoxDecoration(
                color: Get.isDarkMode 
                    ? AppColors.surfaceDark.withOpacity(0.4)
                    : AppColors.backgroundSoft,
                borderRadius: BorderRadius.circular(AppRadius.medium),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
          
          // Card do meio (segundo) - destaque intermediário
          Positioned(
            left: 12,
            right: 12,
            bottom: 8,
            child: Container(
              height: 180,
              decoration: BoxDecoration(
                color: Get.isDarkMode 
                    ? AppColors.surfaceDark.withOpacity(0.7)
                    : AppColors.backgroundSoft,
                borderRadius: BorderRadius.circular(AppRadius.medium),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
          
          // Card principal (topo com conteúdo) - máximo destaque
          Positioned(
            left: 0,
            right: 0,
            bottom: 16,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                height: 184,
                padding: EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: Get.isDarkMode 
                      ? AppColors.surfaceDark 
                      : AppColors.neutralWhite,
                  borderRadius: BorderRadius.circular(AppRadius.medium),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const Spacer(),
                    _buildQuestion(),
                    AbelySpacer.medium(),
                    Divider(
                      color: Get.isDarkMode 
                          ? AppColors.neutralWhite.withOpacity(0.1)
                          : AppColors.borderLine,
                      height: 1,
                    ),
                    AbelySpacer.medium(),
                    _buildFooter(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          DateFormat('dd \'de\' MMMM, yyyy', 'pt_BR').format(date),
          style: Get.textTheme.bodyMedium?.copyWith(
            color: Get.isDarkMode 
                ? AppColors.neutralMuted 
                : AppColors.neutralNormal,
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(AppRadius.circular),
          ),
          child: Text(
            category,
            style: Get.textTheme.labelMedium?.copyWith(
              color: AppColors.neutralWhite,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuestion() {
    return Text(
      question,
      style: Get.textTheme.headlineMedium?.copyWith(
        color: Get.isDarkMode 
            ? AppColors.neutralWhite 
            : AppColors.neutralLoud,
        fontWeight: FontWeight.w600,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildFooter() {
    return Row(
      children: [
        // Avatar
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Get.theme.colorScheme.primary.withOpacity(0.1),
            image: avatarUrl != null
                ? DecorationImage(
                    image: NetworkImage(avatarUrl!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: avatarUrl == null
              ? Icon(
                  FluentIcons.bot_24_regular,
                  size: 20,
                  color: Get.theme.colorScheme.primary,
                )
              : null,
        ),
        AbelySpacer.horizontalMedium(),
        
        // Contador de mensagens
        Expanded(
          child: Text(
            '$messageCount ${messageCount == 1 ? 'nova mensagem' : 'novas mensagens'}',
            style: Get.textTheme.bodyMedium?.copyWith(
              color: Get.isDarkMode 
                  ? AppColors.neutralMuted 
                  : AppColors.neutralNormal,
            ),
          ),
        ),
        
        // Seta
        Icon(
          FluentIcons.arrow_right_24_regular,
          size: 24,
          color: Get.theme.colorScheme.primary,
        ),
      ],
    );
  }

  Widget _buildSendButton() {
    return GestureDetector(
      onTap: onSendMessage,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          border: Border.all(
            color: Get.theme.colorScheme.primary,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(AppRadius.circular),
        ),
        child: Center(
          child: Text(
            'Enviar nova mensagem',
            style: Get.textTheme.titleMedium?.copyWith(
              color: Get.theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}



