import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/features/inner_features/perfil/setup/setup_controller.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/media/uploadbox_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';

/// Página de upload de documentos (Step 2 do setup).
///
/// Permite upload opcional de documentos frente e verso.
class DocumentsPage extends StatelessWidget {
  const DocumentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SetupController>();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Setup'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AbelyTitle(
                text: 'Documentos',
                subtitle: 'Envie fotos do seu documento de identidade',
              ),
              
              AbelySpacer.large(),
              
              // Upload documento frente
              const Text(
                'Frente do RG/CNH',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              AbelySpacer.small(),
              
              Obx(() => AbelyUploadBox(
                imageUrl: controller.documentoFrenteUrl.value,
                onTap: controller.uploadDocumentoFrente,
                isUploading: controller.fazendoUploadFrente.value,
                progress: controller.progressoUploadFrente.value,
              )),
              
              AbelySpacer.large(),
              
              // Upload documento verso
              const Text(
                'Segurando o documento',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              AbelySpacer.small(),
              
              Obx(() => AbelyUploadBox(
                imageUrl: controller.documentoVersoUrl.value,
                onTap: controller.uploadDocumentoVerso,
                isUploading: controller.fazendoUploadVerso.value,
                progress: controller.progressoUploadVerso.value,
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
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Você pode pular esta etapa e adicionar seus documentos depois no perfil',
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
              
              // Botão continuar
              Obx(() => AbelyButton.primary(
                text: 'Continuar',
                onPressed: (controller.carregando.value ||
                        controller.fazendoUploadFrente.value ||
                        controller.fazendoUploadVerso.value)
                    ? null
                    : controller.salvarDocumentos,
                isLoading: controller.carregando.value,
                fullWidth: true,
              )),
              
              AbelySpacer.medium(),
              
              // Botão pular
              Obx(() => AbelyButton.text(
                text: 'Pular',
                onPressed: (controller.carregando.value ||
                        controller.fazendoUploadFrente.value ||
                        controller.fazendoUploadVerso.value)
                    ? null
                    : controller.pularDocumentos,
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
