import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Transition;
import 'package:get/get_navigation/src/routes/transitions_type.dart' as get_transitions;
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/helpers/theme_controller.dart';
import 'package:abely/core/helpers/preferences_helper.dart';
import 'package:abely/core/helpers/logger.dart';
import 'package:abely/features/core_features/auth/helpers/auth_repository.dart';
import 'package:abely/features/core_features/auth/wrapper/wrapper_view.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await PreferencesHelper.init();
  await dotenv.load(fileName: ".env");
  await initializeDateFormatting('pt_BR', null);
  
  // Inicializar Amplify Auth
  await _configurar_amplify();
  
  Get.put(ThemeController());
  
  runApp(const AbelyApp());
}

/// Configura e inicializa o AWS Amplify Auth Cognito.
///
/// Deve ser chamado antes de runApp() para garantir que a autenticação
/// esteja disponível desde o início do aplicativo.
///
/// Em caso de erro crítico, loga o erro mas permite que o app continue
/// (usuário será direcionado para tela de login).
Future<void> _configurar_amplify() async {
  try {
    final auth_repository = AuthRepository();
    await auth_repository.inicializar_amplify();
    
    Logger.info('[Main] Amplify configurado com sucesso');
  } on AmplifyException catch (e) {
    Logger.erro('[Main] erro ao configurar Amplify — ${e.message}');
    
    // app continua mesmo com erro (usuário verá tela de login)
    // decisão: não bloquear app por erro de configuração do Amplify
    // alternativa futura: exibir tela de erro e impedir uso do app
  } catch (e) {
    Logger.erro('[Main] erro inesperado ao configurar Amplify — $e');
  }
}

/// Aplicativo Abely.
class AbelyApp extends StatelessWidget {
  const AbelyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    
    return Obx(
      () => GetMaterialApp(
        key: themeController.themeKey,
        title: 'Abely',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeController.isDark ? ThemeMode.dark : ThemeMode.light,
        home: const WrapperView(),
        defaultTransition: get_transitions.Transition.cupertino,
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }
}
