import 'package:flutter/material.dart';

class NoteWidget extends StatelessWidget {
  final VoidCallback ondelte;
  final String title;
  final String description;

  const NoteWidget({
    super.key,
    required this.ondelte,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: IconButton(
          onPressed: ondelte,
          icon: const Icon(Icons.delete),
        ),
      ),
    );
  }
}
