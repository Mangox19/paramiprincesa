import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FA),

      appBar: AppBar(
        title: const Text(
          "Reportes de Ventas",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _statisticCard(
            title: "Ventas Totales",
            value: "S/ 2,345.00",
            icon: Icons.bar_chart_rounded,
            color: const Color(0xFF7A4DFF),
          ),

          _statisticCard(
            title: "Pedidos del mes",
            value: "87",
            icon: Icons.shopping_bag_rounded,
            color: Colors.orangeAccent,
          ),

          const SizedBox(height: 18),
          const Text(
            "Ventas por Pack",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          SizedBox(height: 240, child: _barChart()),

          const SizedBox(height: 22),
          const Text(
            "Estacionalidad (últimas semanas)",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          SizedBox(height: 240, child: _lineChart()),
        ],
      ),
    );
  }

  /// ----------- TARJETAS ESTADÍSTICAS -----------
  Widget _statisticCard(
      {required String title,
      required String value,
      required IconData icon,
      required Color color}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
              blurRadius: 10,
              color: Colors.black12.withOpacity(0.08),
              offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 40),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600)),
              Text(value,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  /// ---------- GRÁFICA BARRAS (Ventas por Pack) ----------
  BarChart _barChart() {
    return BarChart(
      BarChartData(
        barTouchData: BarTouchData(enabled: true),
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),

        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const labels = ["Pack 6", "Pack 12", "Pack 24"];
                if (value.toInt() >= 0 && value.toInt() < labels.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      labels[value.toInt()],
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),

        barGroups: [
          _bar(0, 32, const Color(0xFF7A4DFF)),
          _bar(1, 51, Colors.orangeAccent),
          _bar(2, 14, Colors.green),
        ],
      ),
    );
  }

  BarChartGroupData _bar(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          width: 22,
          color: color,
          borderRadius: BorderRadius.circular(6),
        ),
      ],
    );
  }

  /// ---------- GRÁFICA LÍNEA (Estacionalidad) ----------
  LineChart _lineChart() {
    return LineChart(
      LineChartData(
        titlesData: FlTitlesData(show: false),
        borderData:
            FlBorderData(border: Border.all(color: Colors.black12, width: 1)),
        gridData: FlGridData(show: false),
        lineBarsData: [
          LineChartBarData(
            isCurved: true,
            barWidth: 4,
            color: const Color(0xFF7A4DFF),
            belowBarData:
                BarAreaData(show: true, color: const Color(0xFF7A4DFF).withOpacity(0.25)),
            dotData: FlDotData(show: false),
            spots: const [
              FlSpot(0, 2),
              FlSpot(1, 5),
              FlSpot(2, 3),
              FlSpot(3, 8),
              FlSpot(4, 6),
              FlSpot(5, 9),
            ],
          ),
        ],
      ),
    );
  }
}
