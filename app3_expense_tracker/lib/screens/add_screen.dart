import 'package:flutter/material.dart';
import '../models/transaction.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final formKey = GlobalKey<FormState>();
  final title = TextEditingController();
  final amount = TextEditingController();
  String category = 'Food';
  bool isIncome = false;
  DateTime date = DateTime.now();

  @override
  void dispose() {
    title.dispose();
    amount.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) {
      setState(() => date = picked);
    }
  }

  void save() {
    if (!formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      Transaction(
        title: title.text.trim(),
        amount: double.parse(amount.text.trim()),
        category: category,
        date: date,
        isIncome: isIncome,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add transaction')),
      body: Form(
        key: formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('This is income'),
                value: isIncome,
                onChanged: (v) => setState(() => isIncome = v),
              ),
              TextFormField(
                controller: title,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) =>
                v == null || v.trim().isEmpty ? 'Enter a title' : null,
              ),
              TextFormField(
                controller: amount,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(labelText: 'Amount'),
                validator: (v) {
                  final n = double.tryParse(v?.trim() ?? '');
                  return n == null || !n.isFinite || n <= 0
                      ? 'Enter a positive number'
                      : null;
                },
              ),
              DropdownButtonFormField<String>(
                initialValue: category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: [
                  for (final c in categories)
                    DropdownMenuItem(value: c, child: Text(c)),
                ],
                onChanged: (v) => category = v!,
              ),
              ListTile(
                title: Text('${date.day}/${date.month}/${date.year}'),
                trailing: const Icon(Icons.calendar_month),
                onTap: pickDate,
              ),
              FilledButton(
                onPressed: save,
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}