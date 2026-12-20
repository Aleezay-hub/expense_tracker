import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/categories.dart';
import '../models/transaction_item.dart';

class ExpenseChart extends StatelessWidget {
  final List<TransactionItem> items;

  const ExpenseChart({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final totals = <String, double>{};
    for (final t in items.where((e) => !e.isIncome)) {
      totals[t.category] = (totals[t.category] ?? 0) + t.amount;
    }

    if (totals.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(30),
        child: Center(child: Text('Add an expense to see the chart')),
      );
    }

    final sum = totals.values.fold(0.0, (a, b) => a + b);

    return Column(
      children: [
        SizedBox(
          height: 220,
          child: PieChart(
            PieChartData(
              sectionsSpace: 3,
              centerSpaceRadius: 45,
              sections: totals.entries.map((e) {
                final cat = findCategory(e.key);
                final percent = e.value / sum * 100;
                return PieChartSectionData(
                  value: e.value,
                  color: cat.color,
                  radius: 60,
                  title: '${percent.toStringAsFixed(0)}%',
                  titleStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 14,
          runSpacing: 8,
          children: totals.keys.map((name) {
            final cat = findCategory(name);
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(radius: 6, backgroundColor: cat.color),
                const SizedBox(width: 6),
                Text(name),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}