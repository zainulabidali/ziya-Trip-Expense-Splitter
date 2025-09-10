import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../models/trip.dart';

class SummaryTab extends StatelessWidget {
  final Trip trip;
  const SummaryTab({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    final total = trip.expenses.fold(0.0, (sum, e) => sum + e.amount);

    // Category-wise breakdown
    final data = <_ChartData>[];
    final categoryMap = <String, double>{};
    for (var e in trip.expenses) {
      categoryMap[e.category] = (categoryMap[e.category] ?? 0) + e.amount;
    }
    categoryMap.forEach((cat, amt) {
      data.add(_ChartData(cat, amt));
    });

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text("Total Spent: ₹${total.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          if (data.isNotEmpty)
            SfCircularChart(
              title: ChartTitle(text: "Expense Categories"),
              legend: Legend(isVisible: true),
              series: <CircularSeries>[
                PieSeries<_ChartData, String>(
                  dataSource: data,
                  xValueMapper: (_ChartData d, _) => d.category,
                  yValueMapper: (_ChartData d, _) => d.amount,
                  dataLabelSettings: const DataLabelSettings(isVisible: true),
                )
              ],
            ),
          const SizedBox(height: 20),
          // Settlement summary (basic version)
          const Text("Settlement calculation coming soon...",
              style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class _ChartData {
  final String category;
  final double amount;
  _ChartData(this.category, this.amount);
}
