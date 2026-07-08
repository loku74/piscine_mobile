import 'package:advanced_diary_app/data/entry.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EntryDetailScreen extends StatelessWidget {
  final Entry entry;
  const EntryDetailScreen({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMMM d, yyyy · h:mm a');
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(entry.title)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    dateFormat.format(entry.createdAt),
                    style: TextStyle(color: colorScheme.onSurfaceVariant),
                  ),
                  const Spacer(),
                  Text(
                    entry.feeling.emoji,
                    style: const TextStyle(fontSize: 24),
                  ),
                ],
              ),
              Text(
                entry.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                entry.content,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
