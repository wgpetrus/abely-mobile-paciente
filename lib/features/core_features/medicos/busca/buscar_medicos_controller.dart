import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o estado e fluxo da tela de busca de médicos.
class BuscarMedicosController extends GetxController {
  final busca_controller = TextEditingController();
  final medicos = <Map<String, dynamic>>[].obs;
  final medicos_exibidos = <Map<String, dynamic>>[].obs;
  final is_loading = true.obs;
  final is_searching = false.obs;

  final especialidade_selecionada = 'Todos'.obs;
  final avaliacao_minima = 0.0.obs;
  final faixapreco_min = 0.0.obs;
  final faixapreco_max = 1000.0.obs;
  final dia_semana = Rx<String?>(null);
  final periodo = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    _carregarMedicos();
  }

  @override
  void onClose() {
    busca_controller.dispose();
    super.onClose();
  }

  /// Carrega lista completa de médicos.
  void _carregarMedicos() {
    is_loading.value = true;
    medicos.value = MockData.medicos;
    medicos_exibidos.value = MockData.medicos;
    is_loading.value = false;
  }

  /// Filtra médicos por nome ou especialidade instantaneamente.
  void buscarMedicos(String query) {
    if (query.isEmpty) {
      medicos_exibidos.value = medicos;
      return;
    }

    medicos_exibidos.value = MockData.buscarMedicosPorNome(query);
  }

  /// Navega para perfil do médico.
  void navegarParaPerfil(String medico_id) {
    Get.back();
    // Navegação para PerfilMedicoView será feita pela view
  }

  /// Seleciona especialidade para filtro.
  void selecionarEspecialidade(String especialidade) {
    especialidade_selecionada.value = especialidade;
  }

  /// Seleciona avaliação mínima para filtro.
  void selecionarAvaliacaoMinima(double avaliacao) {
    avaliacao_minima.value = avaliacao;
  }

  /// Seleciona faixa de preço para filtro.
  void selecionarFaixaPreco(double min, double max) {
    faixapreco_min.value = min;
    faixapreco_max.value = max;
  }

  /// Seleciona dia da semana para filtro.
  void selecionarDiaSemana(String? dia) {
    dia_semana.value = dia;
  }

  /// Seleciona período para filtro.
  void selecionarPeriodo(String? periodoSelecionado) {
    periodo.value = periodoSelecionado;
  }

  /// Aplica filtros selecionados à lista de médicos.
  Future<void> aplicarFiltros() async {
    is_loading.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    var resultado = List<Map<String, dynamic>>.from(medicos);

    if (especialidade_selecionada.value != 'Todos') {
      resultado = resultado.where((medico) {
        return medico['especialidade'] == especialidade_selecionada.value;
      }).toList();
    }

    if (avaliacao_minima.value > 0) {
      resultado = resultado.where((medico) {
        return medico['avaliacao'] >= avaliacao_minima.value;
      }).toList();
    }

    resultado = resultado.where((medico) {
      final preco = medico['precoConsulta'] as double;
      return preco >= faixapreco_min.value && preco <= faixapreco_max.value;
    }).toList();

    if (periodo.value != null) {
      resultado = resultado.where((medico) {
        final horarios = medico['horariosDisponiveis'] as List<dynamic>;
        return _verificarDisponibilidadePeriodo(horarios, periodo.value!);
      }).toList();
    }

    medicos_exibidos.value = resultado;
    is_loading.value = false;
  }

  /// Verifica se há horários disponíveis no período selecionado.
  bool _verificarDisponibilidadePeriodo(List<dynamic> horarios, String periodoSelecionado) {
    for (final horario in horarios) {
      final hora = int.parse(horario.toString().split(':')[0]);
      
      if (periodoSelecionado == 'Manhã' && hora >= 8 && hora < 12) {
        return true;
      } else if (periodoSelecionado == 'Tarde' && hora >= 12 && hora < 18) {
        return true;
      } else if (periodoSelecionado == 'Noite' && hora >= 18 && hora < 22) {
        return true;
      }
    }
    return false;
  }

  /// Limpa todos os filtros e restaura valores padrão.
  void limparFiltros() {
    especialidade_selecionada.value = 'Todos';
    avaliacao_minima.value = 0.0;
    faixapreco_min.value = 0.0;
    faixapreco_max.value = 1000.0;
    dia_semana.value = null;
    periodo.value = null;
    medicos_exibidos.value = medicos;
  }
}
