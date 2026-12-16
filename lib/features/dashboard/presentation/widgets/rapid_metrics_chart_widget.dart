import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';

class BeltsBarChart extends StatelessWidget {
  final Map<String, int> beltDistribution;

  const BeltsBarChart({
    super.key,
    required this.beltDistribution,
  });

  Color _getBeltColor(String beltName) {
    final name = beltName.toUpperCase();
    if (name.contains('AMARELA')) return const Color(0xFFFFC107);
    if (name.contains('LARANJA')) return const Color(0xFFFF7A00);
    if (name.contains('VERDE')) return const Color(0xFF2EA44F);
    if (name.contains('AZUL')) return const Color(0xFF3B82F6);
    if (name.contains('ROXA')) return const Color(0xFF8B5CF6);
    if (name.contains('MARROM')) return const Color(0xFF8B4513);
    if (name.contains('VERMELHA')) return const Color(0xFFDC2626);
    if (name.contains('BRANCA')) return const Color(0xFFE2E8F0);
    return ColorConstants.indigoColor;
  }

  @override
  Widget build(BuildContext context) {
    if (beltDistribution.isEmpty) {
      return const SizedBox(
        height: 180,
        child: Center(
          child: Text(
            'Nenhuma graduação registrada.',
            style: TextStyle(color: ColorConstants.textSecondary, fontSize: 13),
          ),
        ),
      );
    }

    final entries = beltDistribution.entries.toList();
    final maxValue = entries.fold<int>(0, (max, e) => e.value > max ? e.value : max);

    return SizedBox(
      height: 200,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: (maxValue * 1.3).ceilToDouble().clamp(10.0, double.infinity),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(
            show: true,
            border: const Border(
              left: BorderSide(color: ColorConstants.borderColor, width: 1.5),
              bottom: BorderSide(color: ColorConstants.borderColor, width: 1.5),
            ),
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toInt().toString(),
                    style: const TextStyle(
                      color: ColorConstants.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 34,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 && index < entries.length) {
                    final rawLabel = entries[index].key;
                    final displayLabel = rawLabel.length > 7
                        ? '${rawLabel.substring(0, 6)}.'
                        : rawLabel;
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        displayLabel,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: ColorConstants.textPrimary,
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }
                  return const SizedBox();
                },
              ),
            ),
          ),
          barGroups: entries.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;

            return BarChartGroupData(
              x: index,
              showingTooltipIndicators: [0],
              barRods: [
                BarChartRodData(
                  toY: item.value.toDouble(),
                  color: _getBeltColor(item.key),
                  width: 22,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(6),
                  ),
                ),
              ],
            );
          }).toList(),
          barTouchData: BarTouchData(
            enabled: false,
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (_) => Colors.transparent,
              tooltipPadding: EdgeInsets.zero,
              tooltipMargin: 4,
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                return BarTooltipItem(
                  rod.toY.toInt().toString(),
                  const TextStyle(
                    color: ColorConstants.textPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}