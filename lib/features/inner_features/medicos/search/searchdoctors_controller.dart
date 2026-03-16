import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o estado e fluxo da tela de busca de médicos.
class SearchDoctorsController extends GetxController {
  final buscaController = TextEditingController();
  final medicos = <Map<String, dynamic>>[].obs;
  final medicosExibidos = <Map<String, dynamic>>[].obs;
  final carregando = true.obs;
  final buscando = false.obs;

  // Estado dos filtros
  final especialidadeSelecionada = 'Todos'.obs;
  final avaliacaoMinima = 0.0.obs;
  final faixaPrecoMin = 0.0.obs;
  final faixaPrecoMax = 10000.0.obs;
  final diaSemana = Rx<String?>(null);
  final periodo = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    _carregarMedicos();
  }

  @override
  void onClose() {
    buscaController.dispose();
    super.onClose();
  }

  /// Carrega lista completa de médicos.
  void _carregarMedicos() {
    carregando.value = true;
    medicos.value = MockData.medicos;
    medicosExibidos.value = MockData.medicos;
    carregando.value = false;
  }

  /// Filtra médicos por nome ou especialidade.
  void buscarMedicos(String query) {
    if (query.isEmpty) {
      medicosExibidos.value = medicos;
      buscando.value = false;
      return;
    }

    buscando.value = true;

    // Simular delay de busca
    Future.delayed(const Duration(milliseconds: 300), () {
      medicosExibidos.value = MockData.buscarMedicosPorNome(query);
      buscando.value = false;
    });
  }

  /// Navega para perfil do médico.
  void navegarParaPerfil(String medicoId) {
    Get.back();
    // Navegação para DoctorProfileView será feita pela view
  }

  /// Seleciona especialidade para filtro.
  void selecionarEspecialidade(String especialidade) {
    especialidadeSelecionada.value = especialidade;
  }

  /// Seleciona avaliação mínima para filtro.
  void selecionarAvaliacaoMinima(double avaliacao) {
    avaliacaoMinima.value = avaliacao;
  }

  /// Seleciona faixa de preço para filtro.
  void selecionarFaixaPreco(double min, double max) {
    faixaPrecoMin.value = min;
    faixaPrecoMax.value = max;
  }

  /// Seleciona dia da semana para filtro.
  void selecionarDiaSemana(String? dia) {
    diaSemana.value = dia;
  }

  /// Seleciona período para filtro.
  void selecionarPeriodo(String? periodoSelecionado) {
    periodo.value = periodoSelecionado;
  }

  /// Aplica filtros selecionados à lista de médicos.
  Future<void> aplicarFiltros() async {
    carregando.value = true;

    // Simular delay de processamento
    await Future.delayed(const Duration(milliseconds: 500));

    var resultado = List<Map<String, dynamic>>.from(medicos);

    // Filtro por especialidade
    if (especialidadeSelecionada.value != 'Todos') {
      resultado = resultado.where((medico) {
        return medico['especialidade'] == especialidadeSelecionada.value;
      }).toList();
    }

    // Filtro por avaliação mínima
    if (avaliacaoMinima.value > 0) {
      resultado = resultado.where((medico) {
        return medico['avaliacao'] >= avaliacaoMinima.value;
      }).toList();
    }

    // Filtro por faixa de preço
    resultado = resultado.where((medico) {
      final preco = medico['precoConsulta'] as double;
      return preco >= faixaPrecoMin.value && preco <= faixaPrecoMax.value;
    }).toList();

    // Filtro por disponibilidade de período
    if (periodo.value != null) {
      resultado = resultado.where((medico) {
        final horarios = medico['horariosDisponiveis'] as List<dynamic>;
        return _verificarDisponibilidadePeriodo(horarios, periodo.value!);
      }).toList();
    }

    medicosExibidos.value = resultado;
    carregando.value = false;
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
    especialidadeSelecionada.value = 'Todos';
    avaliacaoMinima.value = 0.0;
    faixaPrecoMin.value = 0.0;
    faixaPrecoMax.value = 10000.0;
    diaSemana.value = null;
    periodo.value = null;
    medicosExibidos.value = medicos;
  }
}
