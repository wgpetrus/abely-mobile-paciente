import 'package:abely/core/mocks/mock_data.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da tela de histórico de pagamentos.
class HistoricoPagamentoController extends GetxController {
  final pagamentos = <Map<String, dynamic>>[].obs;
  final pagamentos_exibidos = <Map<String, dynamic>>[].obs;
  final carregando = false.obs;
  final aba_atual = 0.obs;
  final status_filtro = 'Todos'.obs;

  @override
  void onInit() {
    super.onInit();
    carregar_pagamentos();
  }

  /// Carrega pagamentos do MockData com simulação de delay.
  Future<void> carregar_pagamentos() async {
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    final todos_pagamentos = MockData.getPagamentosByPaciente('user123');
    pagamentos.value = todos_pagamentos;
    
    _filtrar_por_aba();

    carregando.value = false;
  }

  /// Filtra pagamentos por status baseado na aba selecionada.
  void filtrar_por_status(String status) {
    status_filtro.value = status;
    _filtrar_por_aba();
  }

  /// Filtra pagamentos por aba selecionada.
  void _filtrar_por_aba() {
    if (status_filtro.value == 'Todos') {
      pagamentos_exibidos.value = List.from(pagamentos);
    } else {
      final status_mapeado = _mapear_status_para_filtro(status_filtro.value);
      pagamentos_exibidos.value = pagamentos
          .where((p) => p['status'] == status_mapeado)
          .toList();
    }

    ordenar_por_data();
  }

  /// Mapeia nome da aba (plural) para status do MockData (singular).
  String _mapear_status_para_filtro(String nomeAba) {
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
  void ordenar_por_data() {
    pagamentos_exibidos.sort((a, b) {
      final data_a = a['dataPagamento'] as DateTime?;
      final data_b = b['dataPagamento'] as DateTime?;

      // pagamentos sem data (pendentes/cancelados) vão para o final
      if (data_a == null && data_b == null) return 0;
      if (data_a == null) return 1;
      if (data_b == null) return -1;

      return data_b.compareTo(data_a);
    });
  }

  /// Navega para detalhes do pagamento (callback para view).
  void navegar_para_detalhes(String paymentId) {
    // view vai chamar Get.to() com DetalhesPagamentoView
  }
}
