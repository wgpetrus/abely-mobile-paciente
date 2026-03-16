import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/divider_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/navigation/chip_widget.dart';
import 'package:abely/core/widgets/inputs/dropdown_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';

/// Bottom sheet de filtros avançados para busca de médicos.
///
/// Usado em múltiplas telas que precisam filtrar médicos por:
/// - Especialidade
/// - Avaliação mínima
/// - Faixa de preço
/// - Disponibilidade (dia da semana e período)
class AbelyDoctorFilters {
  /// Cria a página do Wolt Modal Sheet com os filtros.
  ///
  /// O controller deve ter os seguintes observables e métodos:
  /// - especialidadeSelecionada (RxString)
  /// - avaliacaoMinima (RxDouble)
  /// - faixaPrecoMin, faixaPrecoMax (RxDouble)
  /// - diaSemana, periodo (Rx<String?>)
  /// - selecionarEspecialidade(String)
  /// - selecionarAvaliacaoMinima(double)
  /// - selecionarFaixaPreco(double, double)
  /// - selecionarDiaSemana(String?)
  /// - selecionarPeriodo(String?)
  /// - aplicarFiltros()
  /// - limparFiltros()
  static WoltModalSheetPage buildPage(
    BuildContext context,
    dynamic controller,
  ) {
    return WoltModalSheetPage(
      hasSabGradient: false,
      topBarTitle: Text(
        'Filtros',
        style: Get.textTheme.titleLarge,
      ),
      isTopBarLayerAlwaysVisible: true,
      trailingNavBarWidget: IconButton(
        icon: const Icon(Icons.close),
        onPressed: () => Navigator.of(context).pop(),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Especialidade
            AbelyTitle(text: 'Especialidade'),
            AbelySpacer.small(),
            Obx(() => Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    'Todos',
                    'Cardiologista',
                    'Ortopedista',
                    'Dermatologista',
                    'Pediatra',
                    'Ginecologista',
                    'Psiquiatra',
                    'Psicóloga',
                    'Fisioterapeuta',
                  ].map((especialidade) {
                    return AbelyChip(
                      label: especialidade,
                      isSelected: controller.especialidadeSelecionada.value ==
                          especialidade,
                      onTap: () =>
                          controller.selecionarEspecialidade(especialidade),
                    );
                  }).toList(),
                )),

            AbelySpacer.medium(),
            AbelyDivider(),
            AbelySpacer.medium(),

            // Avaliação mínima
            AbelyTitle(text: 'Avaliação mínima'),
            AbelySpacer.small(),
            Obx(() => Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    {'label': 'Todos', 'value': 0.0},
                    {'label': '4+', 'value': 4.0},
                    {'label': '4.5+', 'value': 4.5},
                    {'label': '5', 'value': 5.0},
                  ].map((item) {
                    final label = item['label'] as String;
                    final value = item['value'] as double;
                    return AbelyChip(
                      label: label,
                      isSelected: controller.avaliacaoMinima.value == value,
                      onTap: () =>
                          controller.selecionarAvaliacaoMinima(value),
                    );
                  }).toList(),
                )),

            AbelySpacer.medium(),
            AbelyDivider(),
            AbelySpacer.medium(),

            // Faixa de preço
            AbelyTitle(text: 'Faixa de preço'),
            AbelySpacer.small(),
            Obx(() => Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    {'label': 'Todos', 'min': 0.0, 'max': 10000.0},
                    {'label': 'Até R\$ 200', 'min': 0.0, 'max': 200.0},
                    {'label': 'R\$ 200-400', 'min': 200.0, 'max': 400.0},
                    {'label': 'R\$ 400+', 'min': 400.0, 'max': 10000.0},
                  ].map((item) {
                    final label = item['label'] as String;
                    final min = item['min'] as double;
                    final max = item['max'] as double;
                    final isSelected =
                        controller.faixaPrecoMin.value == min &&
                            controller.faixaPrecoMax.value == max;
                    return AbelyChip(
                      label: label,
                      isSelected: isSelected,
                      onTap: () => controller.selecionarFaixaPreco(min, max),
                    );
                  }).toList(),
                )),

            AbelySpacer.medium(),
            AbelyDivider(),
            AbelySpacer.medium(),

            // Disponibilidade
            AbelyTitle(text: 'Disponibilidade'),
            AbelySpacer.small(),

            // Dia da semana
            Obx(() => AbelyDropdown<String>(
                  label: 'Dia da semana',
                  items: [
                    const DropdownMenuItem(
                        value: null, child: Text('Qualquer dia')),
                    const DropdownMenuItem(
                        value: 'Segunda', child: Text('Segunda-feira')),
                    const DropdownMenuItem(
                        value: 'Terça', child: Text('Terça-feira')),
                    const DropdownMenuItem(
                        value: 'Quarta', child: Text('Quarta-feira')),
                    const DropdownMenuItem(
                        value: 'Quinta', child: Text('Quinta-feira')),
                    const DropdownMenuItem(
                        value: 'Sexta', child: Text('Sexta-feira')),
                    const DropdownMenuItem(
                        value: 'Sábado', child: Text('Sábado')),
                  ],
                  value: controller.diaSemana.value,
                  onChanged: controller.selecionarDiaSemana,
                )),

            AbelySpacer.small(),

            // Período
            Obx(() => AbelyDropdown<String>(
                  label: 'Período',
                  items: [
                    const DropdownMenuItem(
                        value: null, child: Text('Qualquer período')),
                    const DropdownMenuItem(
                        value: 'Manhã', child: Text('Manhã (08:00-12:00)')),
                    const DropdownMenuItem(
                        value: 'Tarde', child: Text('Tarde (12:00-18:00)')),
                    const DropdownMenuItem(
                        value: 'Noite', child: Text('Noite (18:00-22:00)')),
                  ],
                  value: controller.periodo.value,
                  onChanged: controller.selecionarPeriodo,
                )),

            AbelySpacer.large(),

            // Botões de ação
            AbelyButton.primary(
              text: 'Aplicar Filtros',
              onPressed: () {
                controller.aplicarFiltros();
                Navigator.of(context).pop();
              },
              fullWidth: true,
            ),

            AbelySpacer.small(),

            AbelyButton.text(
              text: 'Limpar Filtros',
              onPressed: () {
                controller.limparFiltros();
              },
            ),
          ],
        ),
      ),
    );
  }
}
