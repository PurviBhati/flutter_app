import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class NiftyChart extends StatelessWidget {
  const NiftyChart({super.key});

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: const FlTitlesData(show: false),

        minX: 0,
        maxX: 6,
        minY: 0,
        maxY: 6,

        lineBarsData: [
          LineChartBarData(
            isCurved: true,
            barWidth: 4,
            spots: const [
              FlSpot(0, 2),
              FlSpot(1, 2.5),
              FlSpot(2, 2.2),
              FlSpot(3, 3.8),
              FlSpot(4, 3.4),
              FlSpot(5, 4.7),
              FlSpot(6, 5.2),
            ],
          ),
        ],
      ),
    );
  }
}
