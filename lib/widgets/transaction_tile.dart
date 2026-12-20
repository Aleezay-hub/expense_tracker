import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/categories.dart';
import '../models/transaction_item.dart';

class TransactionTile extends StatelessWidget {
  final TransactionItem item;
  final VoidCallback onDelete;

  const TransactionTile({super.key, required this.item, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final cat = findCategory(item.category);
    final fmt = NumberFormat.currency(symbol: 'Rs ', decimalDigits: 0);

    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.only(right: 20),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 10),
        elevation: 0,
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: cat.color.withOpacity(0.2),
            child: Icon(cat.icon, color: cat.color),
          ),
          title: Text(item.title,
              style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(
              '${item.category} • ${DateFormat('MMM d, y').format(item.date)}'),
          trailing: Text(
            '${item.isIncome ? '+' : '-'} ${fmt.format(item.amount)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: item.isIncome ? Colors.green : Colors.red,
            ),
          ),
        ),
      ),
    );
  }
}