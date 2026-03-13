import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/features/core_features/auth/wrapper/wrapper_view.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Carregar variáveis de ambiente
  await dotenv.load(fileName: ".env");
  
  // Inicializar formatação de data em português
  await initializeDateFormatting('pt_BR', null);
  
  runApp(const AbelyApp());
}

/// Aplicativo principal Abely.
class AbelyApp extends StatelessWidget {
  const AbelyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Abely',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const WrapperView(),
      defaultTransition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
