import 'dart:math' as math;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

const _bgColor = Color(0xFF0d1b2a);
const _candleUp = Color(0xFF6bcf9b);
const _gridColor = Color(0x33ffffff);

Widget salesChart({required List<dynamic> data, required bool loading}) {
  final spots = <FlSpot>[];
  final labels = <int, String>{};

  if (!loading) {
    for (var i = 0; i < data.length; i++) {
      final item = data[i] as Map<String, dynamic>;
      final bucket = item['bucket']?.toString() ?? '';
      final value =
          (item['netSales'] ?? item['totalSales'] ?? item['totalPay'] ?? 0)
              .toDouble();

      spots.add(FlSpot(i.toDouble(), value));
      labels[i] = bucket;
    }
  }

  double minY = double.infinity;
  double maxY = 0;
  for (final s in spots) {
    minY = math.min(minY, s.y);
    maxY = math.max(maxY, s.y);
  }
  if (minY == double.infinity) minY = 0;
  final pad = maxY > minY ? (maxY - minY) * 0.1 : 10;
  final chartMinY = math.max(0, minY - pad);
  final chartMaxY = maxY + pad;

  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: _bgColor,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      spacing: 32,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 245,
          child: loading
              ? const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(_candleUp),
                  ),
                )
              : spots.isEmpty
              ? const Center(
                  child: Text(
                    'No data',
                    style: TextStyle(color: Colors.white70),
                  ),
                )
              : LineChart(
                  LineChartData(
                    minY: chartMinY.toDouble(),
                    maxY: chartMaxY,
                    gridData: FlGridData(
                      show: true,
                      getDrawingHorizontalLine: (value) =>
                          const FlLine(color: _gridColor, strokeWidth: 1),
                      getDrawingVerticalLine: (value) =>
                          const FlLine(color: _gridColor, strokeWidth: 1),
                    ),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 46,
                          getTitlesWidget: (value, meta) => Text(
                            value.toInt().toString(),
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1,
                          getTitlesWidget: (value, meta) {
                            final label = labels[value.toInt()] ?? '';
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                label,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 10,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    borderData: FlBorderData(
                      show: true,
                      border: const Border(
                        left: BorderSide(color: Colors.white24),
                        bottom: BorderSide(color: Colors.white24),
                      ),
                    ),
                    lineBarsData: [
                      LineChartBarData(
                        spots: spots,
                        isCurved: true,
                        barWidth: 3,
                        color: _candleUp,
                        isStrokeCapRound: true,
                        belowBarData: BarAreaData(
                          show: true,
                          color: _candleUp.withValues(),
                        ),
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, percent, bar, index) =>
                              FlDotCirclePainter(
                                radius: 3,
                                color: Colors.white,
                                strokeColor: _candleUp,
                                strokeWidth: 1.5,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    ),
  );
}
