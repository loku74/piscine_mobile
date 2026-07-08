import 'package:advanced_diary_app/auth.dart';
import 'package:advanced_diary_app/data/entry.dart';
import 'package:advanced_diary_app/utils/format_day.dart';
import 'package:flutter/material.dart';

class EntryFormScreen extends StatefulWidget {
  const EntryFormScreen({super.key});

  @override
  State<EntryFormScreen> createState() => _EntryFormScreenState();
}

class _EntryFormScreenState extends State<EntryFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  Feeling _feeling = Feeling.neutral;
  bool _saving = false;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);

    try {
      await supabase.from('entry').insert({
        'title': _titleController.text.trim(),
        'content': _contentController.text.trim(),
        'feeling': _feeling.name,
        'user_id': supabase.auth.currentUser!.id,
      });

      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to save: $e')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("New entry"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: _saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.check),
            onPressed: _saving ? null : _save,
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                Text(formatDay(DateTime.now())),
                TextFormField(
                  controller: _titleController,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: const InputDecoration(
                    hintText: "Title",
                    border: InputBorder.none,
                  ),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? "Please enter a title"
                      : null,
                ),
                Row(
                  spacing: 8,
                  children: Feeling.values.map((feeling) {
                    final selected = feeling == _feeling;
                    return ChoiceChip(
                      label: Text(
                        feeling.emoji,
                        style: const TextStyle(fontSize: 20),
                      ),
                      selected: selected,
                      onSelected: (_) => setState(() => _feeling = feeling),
                      backgroundColor: colorScheme.surfaceBright,
                      selectedColor: colorScheme.primary.withValues(alpha: 0.2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                        side: BorderSide(
                          color: selected
                              ? colorScheme.primary
                              : Colors.black12,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                TextFormField(
                  controller: _contentController,
                  maxLines: null,
                  minLines: 6,
                  style: const TextStyle(fontSize: 16, height: 1.5),
                  decoration: const InputDecoration(
                    hintText: "Write your thoughts...",
                    border: InputBorder.none,
                  ),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? "Please write something"
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
