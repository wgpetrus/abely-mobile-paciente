import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/divider_widget.dart';
import 'package:abely/core/widgets/navigation/chip_widget.dart';
import 'package:abely/core/widgets/inputs/dropdown_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/app_theme.dart';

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
        style: Get.textTheme.titleLarge?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      isTopBarLayerAlwaysVisible: true,
      trailingNavBarWidget: IconButton(
        icon: const Icon(Icons.close_rounded, size: 24),
        onPressed: () => Navigator.of(context).pop(),
        padding: const EdgeInsets.all(AppSpacing.sm),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.xxl / 1.5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Especialidade
            AbelyTitle(text: 'Especialidade'),
            SizedBox(height: AppSpacing.md),
            Obx(() => Wrap(
                  spacing: 8,
                  runSpacing: 8,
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

            const SizedBox(height: 20),
            AbelyDivider(),
            const SizedBox(height: 20),

            // Avaliação mínima
            AbelyTitle(text: 'Avaliação mínima'),
            SizedBox(height: AppSpacing.md),
            Obx(() => Wrap(
                  spacing: 8,
                  runSpacing: 8,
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

            const SizedBox(height: 20),
            AbelyDivider(),
            const SizedBox(height: 20),

            // Faixa de preço
            AbelyTitle(text: 'Faixa de preço'),
            SizedBox(height: AppSpacing.md),
            Obx(() => Wrap(
                  spacing: 8,
                  runSpacing: 8,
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

            const SizedBox(height: 20),
            AbelyDivider(),
            const SizedBox(height: 20),

            // Disponibilidade
            AbelyTitle(text: 'Disponibilidade'),
            SizedBox(height: AppSpacing.md),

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

            SizedBox(height: AppSpacing.md),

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

            const SizedBox(height: 32),

            // Botões de ação
            AbelyButton.primary(
              text: 'Aplicar Filtros',
              onPressed: () {
                controller.aplicarFiltros();
                Navigator.of(context).pop();
              },
              fullWidth: true,
            ),

            SizedBox(height: AppSpacing.md),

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
