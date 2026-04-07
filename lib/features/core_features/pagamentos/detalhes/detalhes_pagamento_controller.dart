import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o estado e fluxo da tela de detalhes do pagamento
class DetalhesPagamentoController extends GetxController {
  final pagamento = Rx<Map<String, dynamic>?>(null);
  final is_loading = false.obs;
  final pagamento_id = ''.obs;

  /// Carrega detalhes do pagamento do MockData
  Future<void> carregarDetalhes(String id) async {
    pagamento_id.value = id;
    is_loading.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    pagamento.value = MockData.getPagamentoById(id);

    is_loading.value = false;
  }

  /// Simula download do recibo
  void baixarRecibo() {
    // Callback para view exibir snackbar
  }

  /// Callback para view exibir dialog de confirmação de reembolso
  void solicitarReembolso() {
    // View gerencia dialog
  }

  /// Simula solicitação de reembolso
  Future<void> confirmarReembolso() async {
    is_loading.value = true;

    await Future.delayed(const Duration(seconds: 1));

    is_loading.value = false;

    // Callback para view exibir snackbar de sucesso
  }
}
