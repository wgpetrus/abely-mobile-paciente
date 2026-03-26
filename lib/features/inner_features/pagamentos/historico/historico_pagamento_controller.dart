import 'package:abely/core/mocks/mock_data.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da tela de histórico de pagamentos.
class HistoricoPagamentoController extends GetxController {
  final pagamentos = <Map<String, dynamic>>[].obs;
  final pagamentosExibidos = <Map<String, dynamic>>[].obs;
  final carregando = false.obs;
  final abaAtual = 0.obs;
  final statusFiltro = 'Todos'.obs;

  @override
  void onInit() {
    super.onInit();
    carregarPagamentos();
  }

  /// Carrega pagamentos do MockData com simulação de delay.
  Future<void> carregarPagamentos() async {
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    final todosPagamentos = MockData.getPagamentosByPaciente('user123');
    pagamentos.value = todosPagamentos;
    
    _filtrarPorAba();

    carregando.value = false;
  }

  /// Filtra pagamentos por status baseado na aba selecionada.
  void filtrarPorStatus(String status) {
    statusFiltro.value = status;
    _filtrarPorAba();
  }

  /// Filtra pagamentos por aba selecionada.
  void _filtrarPorAba() {
    if (statusFiltro.value == 'Todos') {
      pagamentosExibidos.value = List.from(pagamentos);
    } else {
      final statusMapeado = _mapearStatusParaFiltro(statusFiltro.value);
      pagamentosExibidos.value = pagamentos
          .where((p) => p['status'] == statusMapeado)
          .toList();
    }

    ordenarPorData();
  }

  /// Mapeia nome da aba (plural) para status do MockData (singular).
  String _mapearStatusParaFiltro(String nomeAba) {
    switch (nomeAba) {
      case 'Pagos':
        return 'pago';
      case 'Pendentes':
        return 'pendente';
      case 'Cancelados':
        return 'cancelado';
      default:
        return nomeAba.toLowerCase();
    }
  }

  /// Ordena pagamentos por data decrescente (mais recente primeiro).
  void ordenarPorData() {
    pagamentosExibidos.sort((a, b) {
      final dataA = a['dataPagamento'] as DateTime?;
      final dataB = b['dataPagamento'] as DateTime?;

      // pagamentos sem data (pendentes/cancelados) vão para o final
      if (dataA == null && dataB == null) return 0;
      if (dataA == null) return 1;
      if (dataB == null) return -1;

      return dataB.compareTo(dataA);
    });
  }

  /// Navega para detalhes do pagamento (callback para view).
  void navegarParaDetalhes(String paymentId) {
    // view vai chamar Get.to() com DetalhesPagamentoView
  }
}
