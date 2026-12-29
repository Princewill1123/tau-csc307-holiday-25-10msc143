import 'package:flutter/material.dart';
import '../logic/calculator.dart';
import '../theme.dart';

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

// The mixin keeps your courses when you switch tabs
class _CgpaTabState extends State<CgpaTab>
    with AutomaticKeepAliveClientMixin {
  final formKey = GlobalKey<FormState>();
  final title = TextEditingController();
  final unit = TextEditingController();
  final courses = <Course>[];
  String grade = 'A';

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    title.dispose();
    unit.dispose();
    super.dispose();
  }

  void add() {
    if (!formKey.currentState!.validate()) return;
    setState(() {
      courses.add(
        Course(title.text.trim(), int.parse(unit.text.trim()), grade),
      );
      title.clear();
      unit.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'GPA ${gpa(courses).toStringAsFixed(2)}',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Neon.pink,
          ),
        ),
        Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: title,
                decoration: const InputDecoration(labelText: 'Course code'),
                validator: (v) =>
                v == null || v.trim().isEmpty ? 'Enter a course' : null,
              ),
              TextFormField(
                controller: unit,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Credit units'),
                validator: (v) {
                  final n = int.tryParse(v?.trim() ?? '');
                  return n == null || n <= 0 || n > 12
                      ? 'Enter 1 to 12'
                      : null;
                },
              ),
              DropdownButtonFormField<String>(
                initialValue: grade,
                decoration: const InputDecoration(labelText: 'Grade'),
                items: [
                  for (final g in gradePoints.keys)
                    DropdownMenuItem(value: g, child: Text(g)),
                ],
                onChanged: (v) => grade = v!,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        FilledButton(onPressed: add, child: const Text('Add course')),
        for (final c in courses)
          ListTile(
            title: Text(c.title),
            subtitle: Text('${c.units} units, grade ${c.grade}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => setState(() => courses.remove(c)),
            ),
          ),
      ],
    );
  }
}