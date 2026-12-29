import 'package:flutter/material.dart';
import '../logic/calculator.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab> {
  final input = TextEditingController();
  String category = 'Temperature';
  String from = 'Celsius';
  String to = 'Fahrenheit';

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  Widget picker(
      String value,
      Iterable<String> items,
      ValueChanged<String> onPick,
      ) {
    return DropdownButton<String>(
      value: value,
      isExpanded: true,
      items: [
        for (final i in items)
          DropdownMenuItem(value: i, child: Text(i)),
      ],
      onChanged: (v) => setState(() => onPick(v!)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final value = double.tryParse(input.text.trim());
    final negative = category != 'Temperature' && (value ?? 0) < 0;

    var result = 'Enter a number';
    if (negative) {
      result = 'Value cannot be negative';
    } else if (value != null && value.isFinite) {
      result = '${convert(value, from, to).toStringAsFixed(2)} $to';
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        picker(category, units.keys, (v) {
          category = v;
          from = units[v]![0];
          to = units[v]![1];
        }),
        TextField(
          controller: input,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          decoration: const InputDecoration(labelText: 'Value'),
          onChanged: (_) => setState(() {}),
        ),
        picker(from, units[category]!, (v) => from = v),
        picker(to, units[category]!, (v) => to = v),
        const SizedBox(height: 24),
        Text(
          result,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ],
    );
  }
}