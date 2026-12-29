import 'package:flutter/material.dart';
import '../models/note.dart';
import '../theme.dart';
import 'editor_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final List<Note> notes = [];
  String query = '';

  List<Note> get filtered {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return notes;
    return notes
        .where(
          (n) =>
      n.title.toLowerCase().contains(q) ||
          n.body.toLowerCase().contains(q),
    )
        .toList();
  }

  Future<void> openEditor({Note? existing}) async {
    final result = await Navigator.push<Note>(
      context,
      MaterialPageRoute(builder: (_) => EditorScreen(existing: existing)),
    );
    if (result == null || !mounted) return;

    setState(() {
      if (existing == null) {
        notes.insert(0, result);
      } else {
        existing.title = result.title;
        existing.body = result.body;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final list = filtered;

    return Scaffold(
      appBar: AppBar(title: const Text('Notes & Tasks')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => openEditor(),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search notes...',
              ),
              onChanged: (v) => setState(() => query = v),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: list.isEmpty
                  ? const Center(
                child: Text('No notes yet. Tap + to create one.'),
              )
                  : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final note = list[index];
                  return Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: note.isDone,
                        activeColor: Neon.cyan,
                        onChanged: (v) =>
                            setState(() => note.isDone = v ?? false),
                      ),
                      title: Text(
                        note.title,
                        style: TextStyle(
                          decoration: note.isDone
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle: note.body.isEmpty
                          ? null
                          : Text(
                        note.body,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () => openEditor(existing: note),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () =>
                            setState(() => notes.remove(note)),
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