import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o estado e fluxo da tela de busca de médicos.
class BuscarMedicosController extends GetxController {
  final busca_controller = TextEditingController();
  final medicos = <Map<String, dynamic>>[].obs;
  final medicos_exibidos = <Map<String, dynamic>>[].obs;
  final carregando = true.obs;
  final esta_buscando = false.obs;

  // Estado dos filtros
  final especialidade_selecionada = 'Todos'.obs;
  final avaliacao_minima = 0.0.obs;
  final faixa_preco_min = 0.0.obs;
  final faixa_preco_max = 1000.0.obs;
  final dia_semana = Rx<String?>(null);
  final periodo = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    _carregar_medicos();
  }

  @override
  void onClose() {
    busca_controller.dispose();
    super.onClose();
  }

  /// Carrega lista completa de médicos.
  void _carregar_medicos() {
    carregando.value = true;
    medicos.value = MockData.medicos;
    medicos_exibidos.value = MockData.medicos;
    carregando.value = false;
  }

  /// Filtra médicos por nome ou especialidade instantaneamente.
  void buscar_medicos(String query) {
    if (query.isEmpty) {
      medicos_exibidos.value = medicos;
      return;
    }

    medicos_exibidos.value = MockData.buscarMedicosPorNome(query);
  }

  /// Navega para perfil do médico.
  void navegar_para_perfil(String medico_id) {
    Get.back();
    // Navegação para PerfilMedicoView será feita pela view
  }

  /// Seleciona especialidade para filtro.
  void selecionar_especialidade(String especialidade) {
    especialidade_selecionada.value = especialidade;
  }

  /// Seleciona avaliação mínima para filtro.
  void selecionar_avaliacao_minima(double avaliacao) {
    avaliacao_minima.value = avaliacao;
  }

  /// Seleciona faixa de preço para filtro.
  void selecionar_faixa_preco(double min, double max) {
    faixa_preco_min.value = min;
    faixa_preco_max.value = max;
  }

  /// Seleciona dia da semana para filtro.
  void selecionar_dia_semana(String? dia) {
    dia_semana.value = dia;
  }

  /// Seleciona período para filtro.
  void selecionar_periodo(String? periodoSelecionado) {
    periodo.value = periodoSelecionado;
  }

  /// Aplica filtros selecionados à lista de médicos.
  Future<void> aplicar_filtros() async {
    carregando.value = true;

    // Simular delay de processamento
    await Future.delayed(const Duration(milliseconds: 500));

    var resultado = List<Map<String, dynamic>>.from(medicos);

    // Filtro por especialidade
    if (especialidade_selecionada.value != 'Todos') {
      resultado = resultado.where((medico) {
        return medico['especialidade'] == especialidade_selecionada.value;
      }).toList();
    }

    // Filtro por avaliação mínima
    if (avaliacao_minima.value > 0) {
      resultado = resultado.where((medico) {
        return medico['avaliacao'] >= avaliacao_minima.value;
      }).toList();
    }

    // Filtro por faixa de preço
    resultado = resultado.where((medico) {
      final preco = medico['precoConsulta'] as double;
      return preco >= faixa_preco_min.value && preco <= faixa_preco_max.value;
    }).toList();

    // Filtro por disponibilidade de período
    if (periodo.value != null) {
      resultado = resultado.where((medico) {
        final horarios = medico['horariosDisponiveis'] as List<dynamic>;
        return _verificar_disponibilidade_periodo(horarios, periodo.value!);
      }).toList();
    }

    medicos_exibidos.value = resultado;
    carregando.value = false;
  }

  /// Verifica se há horários disponíveis no período selecionado.
  bool _verificar_disponibilidade_periodo(List<dynamic> horarios, String periodoSelecionado) {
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
  void limpar_filtros() {
    especialidade_selecionada.value = 'Todos';
    avaliacao_minima.value = 0.0;
    faixa_preco_min.value = 0.0;
    faixa_preco_max.value = 1000.0;
    dia_semana.value = null;
    periodo.value = null;
    medicos_exibidos.value = medicos;
  }
}
