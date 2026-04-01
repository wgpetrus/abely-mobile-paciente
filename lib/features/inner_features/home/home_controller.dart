import 'package:get/get.dart';

/// Gerencia o estado e fluxo da tela principal com navegação por abas.
class HomeController extends GetxController {
  final indice_atual = 0.obs;

  /// Muda para a aba selecionada.
  void mudar_aba(int indice) {
    indice_atual.value = indice;
  }
}
