import 'package:flutter/material.dart';
import '../models/transaction_item.dart';
import '../services/storage_service.dart';
import '../widgets/add_transaction_sheet.dart';
import '../widgets/balance_card.dart';
import '../widgets/transaction_tile.dart';
import '../widgets/expense_chart.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _storage = StorageService();
  List<TransactionItem> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await _storage.loadTransactions();
    items.sort((a, b) => b.date.compareTo(a.date));
    setState(() {
      _items = items;
      _loading = false;
    });
  }

  void _addItem(TransactionItem item) {
    setState(() {
      _items.add(item);
      _items.sort((a, b) => b.date.compareTo(a.date));
    });
    _storage.saveTransactions(_items);
  }

  void _deleteItem(String id) {
    setState(() => _items.removeWhere((e) => e.id == id));
    _storage.saveTransactions(_items);
  }

  void _openForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddTransactionSheet(onAdd: _addItem),
    );
  }

  double get _income => _items
      .where((e) => e.isIncome)
      .fold(0.0, (sum, e) => sum + e.amount);

  double get _expense => _items
      .where((e) => !e.isIncome)
      .fold(0.0, (sum, e) => sum + e.amount);

   @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Expense Tracker',
              style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _openForm,
          icon: const Icon(Icons.add),
          label: const Text('Add'),
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    BalanceCard(income: _income, expense: _expense),
                    const SizedBox(height: 12),
                    const TabBar(
                      tabs: [
                        Tab(text: 'Transactions'),
                        Tab(text: 'Chart'),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: TabBarView(
                        children: [
                          _items.isEmpty
                              ? const Center(
                                  child: Text(
                                      'No transactions yet.\nTap Add to start.',
                                      textAlign: TextAlign.center))
                              : ListView.builder(
                                  padding: const EdgeInsets.only(bottom: 90),
                                  itemCount: _items.length,
                                  itemBuilder: (_, i) => TransactionTile(
                                    item: _items[i],
                                    onDelete: () => _deleteItem(_items[i].id),
                                  ),
                                ),
                          SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: ExpenseChart(items: _items),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}