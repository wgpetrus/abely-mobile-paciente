import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:abely/core/helpers/preferences_helper.dart';

/// Gerencia o tema do aplicativo (claro/escuro).
class ThemeController extends GetxController {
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
    _isDark.value = PreferencesHelper.obter_tema_escuro();
  }

  void toggleTheme() {
    _isDark.value = !_isDark.value;
    _themeKey.value++;
    PreferencesHelper.salvar_tema_escuro(_isDark.value);
    Get.changeThemeMode(_isDark.value ? ThemeMode.dark : ThemeMode.light);
  }
}
