import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../theme.dart';
import 'add_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Transaction> items = [];
  String filter = 'All';

  double get totalIncome => items
      .where((t) => t.isIncome)
      .fold(0, (sum, t) => sum + t.amount);

  double get totalExpense => items
      .where((t) => !t.isIncome)
      .fold(0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpense;

  List<Transaction> get filtered => filter == 'All'
      ? items
      : items.where((t) => t.category == filter).toList();

  Future<void> openAdd() async {
    final result = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (result != null && mounted) {
      setState(() => items.insert(0, result));
    }
  }

  Widget summaryTile(String label, double value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.7)),
        ),
        child: Column(
          children: [
            Text(label, style: TextStyle(color: color)),
            const SizedBox(height: 4),
            Text(
              '₦${value.toStringAsFixed(0)}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = filtered;

    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker')),
      floatingActionButton: FloatingActionButton(
        onPressed: openAdd,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                summaryTile('Income', totalIncome, Neon.cyan),
                const SizedBox(width: 10),
                summaryTile('Expense', totalExpense, Neon.pink),
                const SizedBox(width: 10),
                summaryTile('Balance', balance, Neon.purple),
              ],
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: filter,
              decoration: const InputDecoration(labelText: 'Filter by category'),
              items: [
                for (final c in ['All', ...categories])
                  DropdownMenuItem(value: c, child: Text(c)),
              ],
              onChanged: (v) => setState(() => filter = v!),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: list.isEmpty
                  ? const Center(
                child: Text('No transactions yet. Tap + to add one.'),
              )
                  : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final t = list[index];
                  final color = t.isIncome ? Neon.cyan : Neon.pink;
                  return Card(
                    child: ListTile(
                      leading: Icon(
                        t.isIncome
                            ? Icons.arrow_downward
                            : Icons.arrow_upward,
                        color: color,
                      ),
                      title: Text(t.title),
                      subtitle: Text(
                        '${t.category} • ${t.date.day}/${t.date.month}/${t.date.year}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${t.isIncome ? '+' : '-'}₦${t.amount.toStringAsFixed(0)}',
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () =>
                                setState(() => items.remove(t)),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}