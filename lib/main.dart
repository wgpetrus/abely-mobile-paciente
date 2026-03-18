import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/controllers/theme_controller.dart';
import 'package:abely/features/core_features/auth/wrapper/wrapper_view.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await GetStorage.init();
  await dotenv.load(fileName: ".env");
  await initializeDateFormatting('pt_BR', null);
  
  Get.put(ThemeController());
  
  runApp(const AbelyApp());
}

/// Aplicativo principal Abely.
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
        defaultTransition: Transition.cupertino,
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }
}
