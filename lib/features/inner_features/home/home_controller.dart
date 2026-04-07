import 'package:get/get.dart';

/// Gerencia o estado e fluxo da tela principal com navegação por abas.
class HomeController extends GetxController {
  final current_index = 0.obs;

  /// Muda para a aba selecionada.
  void mudarAba(int indice) {
    current_index.value = indice;
  }
}
