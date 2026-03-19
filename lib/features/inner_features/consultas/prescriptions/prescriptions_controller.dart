import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da tela de receitas médicas.
class PrescriptionsController extends GetxController {
  final receitas = <Map<String, dynamic>>[].obs;
  final carregando = false.obs;
  final abaAtual = 0.obs;
  final statusFiltro = 'Todas'.obs;

  @override
  void onInit() {
    super.onInit();
    carregarReceitas();
  }

  /// Carrega receitas do MockData com simulação de delay.
  Future<void> carregarReceitas() async {
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    receitas.value = MockData.receitas;

    carregando.value = false;
  }

  /// Filtra receitas por status.
  void filtrarPorStatus(String status) {
    statusFiltro.value = status;

    if (status == 'Todas') {
      receitas.value = MockData.receitas;
    } else {
      // Mapear plural para singular conforme MockData
      final statusMap = {
        'Ativas': 'ativa',
        'Vencidas': 'vencida',
      };
      final statusMockData = statusMap[status] ?? status.toLowerCase();
      receitas.value = MockData.getReceitasByStatus(statusMockData);
    }
  }

  /// Verifica se receita está ativa ou vencida baseado na validade.
  bool verificarValidade(DateTime validade) {
    return validade.isAfter(DateTime.now());
  }

  /// Simula visualização de receita em PDF.
  void visualizarReceita(String id) {
    AbelySnackbar.info('Visualização de PDF será implementada em breve');
  }

  /// Simula compartilhamento de receita.
  void compartilharReceita(String id) {
    AbelySnackbar.success('Receita compartilhada!');
  }
}
