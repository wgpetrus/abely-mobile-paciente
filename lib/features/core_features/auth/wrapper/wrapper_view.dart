import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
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
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // logo do app centralizado
            SvgPicture.asset(
              'lib/assets/images/logo/abely-logo.svg',
              width: 70,
              height: 70,
              colorFilter: const ColorFilter.mode(
                AppColors.neutralWhite,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 48),
          child: Container(
            height: Get.height * 0.075,
            alignment: Alignment.center,
            child: AbelyLoading.general(color: AppColors.neutralWhite),
          ),
        ),
      ),
    );
  }
}
