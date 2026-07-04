import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class TemperatureChart extends StatelessWidget {
  final List<Map<String, dynamic>> data;

  const TemperatureChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Center(child: Text('Aucune donnée'));
    }

    final temps = data
        .map((e) => (e['temperature'] ?? e['temp'] ?? 0.0).toDouble())
        .toList();
    final hums =
        data.map((e) => (e['humidite'] ?? e['hum'] ?? 0.0).toDouble()).toList();
    final dates = data
        .map((e) => DateTime.parse(
            e['date_mesure'] ?? e['date'] ?? DateTime.now().toIso8601String()))
        .toList();

    return AspectRatio(
      aspectRatio: 1.7,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: true),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: true, reservedSize: 40),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: true),
          lineBarsData: [
            // Température
            LineChartBarData(
              spots: List.generate(
                  temps.length, (i) => FlSpot(i.toDouble(), temps[i])),
              isCurved: true,
              color: Colors.orange,
              barWidth: 3,
              dotData: FlDotData(show: false),
            ),
            // Humidité
            LineChartBarData(
              spots: List.generate(
                  hums.length, (i) => FlSpot(i.toDouble(), hums[i])),
              isCurved: true,
              color: Colors.blue,
              barWidth: 3,
              dotData: FlDotData(show: false),
            ),
          ],
        ),
      ),
    );
  }
}
