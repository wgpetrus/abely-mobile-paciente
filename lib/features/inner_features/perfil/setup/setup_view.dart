import 'package:flutter/material.dart';
import 'package:abely/features/inner_features/perfil/setup/setup_binding.dart';
import 'package:abely/features/inner_features/perfil/setup/pages/personalinfo_page.dart';

/// View de entrada do fluxo de setup inicial do perfil.
///
/// Instancia o controller e exibe a primeira página (Personal Info).
class SetupView extends StatelessWidget {
  const SetupView({super.key});

  @override
  Widget build(BuildContext context) {
    // Binding registra o controller automaticamente
    SetupBinding().dependencies();
    
    return const PersonalInfoPage();
  }
}
