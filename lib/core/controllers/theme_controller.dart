import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/material.dart';

/// Gerencia o tema do aplicativo (claro/escuro).
class ThemeController extends GetxController {
  // TODO: Decisão futura - GetStorage vs SharedPreferences
  // Avaliar se mantém GetStorage ou migra para SharedPreferences (package aprovado)
  final _storage = GetStorage();
  final _isDark = false.obs;
  final _themeKey = 0.obs;

  bool get isDark => _isDark.value;
  Key get themeKey => ValueKey(_themeKey.value);

  @override
  void onInit() {
    super.onInit();
    _carregarTema();
  }

  void _carregarTema() {
    final saved = _storage.read('is_dark_mode') ?? false;
    _isDark.value = saved;
  }

  void toggleTheme() {
    _isDark.value = !_isDark.value;
    _themeKey.value++;
    _storage.write('is_dark_mode', _isDark.value);
    Get.changeThemeMode(_isDark.value ? ThemeMode.dark : ThemeMode.light);
  }
}
