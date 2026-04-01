import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/features/inner_features/perfil/editar/editar_perfil_controller.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/media/uploadbox_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';

/// Página de edição de documentos do perfil.
///
/// Permite atualizar documentos frente e verso.
class EditarDocumentosView extends StatelessWidget {
  const EditarDocumentosView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EditarPerfilController>();
    
    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Editar Documentos',
        showBackButton: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AbelyTitle(
                text: 'Documentos',
                subtitle: 'Atualize as fotos do seu documento de identidade',
              ),
              
              AbelySpacer.large(),
              
              // Upload documento frente
              const Text(
                'Documento (Frente)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              AbelySpacer.small(),
              
              Obx(() => AbelyUploadBox(
                imageUrl: controller.documento_frente_url.value,
                onTap: controller.upload_documento_frente,
                isUploading: controller.fazendo_upload_frente.value,
                progress: controller.progresso_upload_frente.value,
              )),
              
              AbelySpacer.large(),
              
              // Upload documento verso
              const Text(
                'Documento (Verso)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              AbelySpacer.small(),
              
              Obx(() => AbelyUploadBox(
                imageUrl: controller.documento_verso_url.value,
                onTap: controller.upload_documento_verso,
                isUploading: controller.fazendo_upload_verso.value,
                progress: controller.progresso_upload_verso.value,
              )),
              
              AbelySpacer.xlarge(),
              
              // Informação adicional
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Get.theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 20,
                      color: Get.theme.colorScheme.primary,
                    ),
                    AbelySpacer.horizontalMedium(),
                    Expanded(
                      child: Text(
                        'Mantenha seus documentos atualizados para facilitar o atendimento',
                        style: TextStyle(
                          fontSize: 12,
                          color: Get.theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              AbelySpacer.xlarge(),
              
              // Botão salvar
              Obx(() => AbelyButton.primary(
                text: 'Salvar',
                onPressed: (controller.carregando.value ||
                        controller.fazendo_upload_frente.value ||
                        controller.fazendo_upload_verso.value)
                    ? null
                    : controller.salvar_documentos,
                isLoading: controller.carregando.value,
                fullWidth: true,
              )),
              
              AbelySpacer.large(),
            ],
          ),
        ),
      ),
    );
  }
}
