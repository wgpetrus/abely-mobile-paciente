import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o estado e fluxo da tela de detalhes do pagamento
class DetalhesPagamentoController extends GetxController {
  final pagamento = Rx<Map<String, dynamic>?>(null);
  final carregando = false.obs;
  final payment_id = ''.obs;

  /// Carrega detalhes do pagamento do MockData
  Future<void> carregar_detalhes(String id) async {
    payment_id.value = id;
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    pagamento.value = MockData.getPagamentoById(id);

    carregando.value = false;
  }

  /// Simula download do recibo
  void baixar_recibo() {
    // Callback para view exibir snackbar
  }

  /// Callback para view exibir dialog de confirmação de reembolso
  void solicitar_reembolso() {
    // View gerencia dialog
  }

  /// Simula solicitação de reembolso
  Future<void> confirmar_reembolso() async {
    carregando.value = true;

    await Future.delayed(const Duration(seconds: 1));

    carregando.value = false;

    // Callback para view exibir snackbar de sucesso
  }
}
