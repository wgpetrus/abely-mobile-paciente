import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'wrapper_controller.dart';

/// Tela de wrapper (checkpoint inicial do aplicativo).
///
/// Exibe logo centralizado e indicador de carregamento enquanto
/// verifica o estado do usuário e navega para a rota apropriada.
class WrapperView extends StatelessWidget {
  const WrapperView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(WrapperController());

    return Scaffold(
      backgroundColor: Get.theme.colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // logo do app centralizado
            Icon(
              Icons.local_hospital,
              size: 120,
              color: Get.theme.colorScheme.primary,
            ),
            const SizedBox(height: 24),
            Text(
              'Abely',
              style: Get.textTheme.headlineLarge?.copyWith(
                color: Get.theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          height: Get.height * 0.075,
          alignment: Alignment.center,
          child: SizedBox(
            width: Get.height * 0.075,
            height: Get.height * 0.075,
            child: CircularProgressIndicator(
              color: Get.theme.colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
