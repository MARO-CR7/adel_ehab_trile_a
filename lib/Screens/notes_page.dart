import 'package:adel_ehab_trile_a/Screens/profile.dart';
import 'package:adel_ehab_trile_a/Screens/add_notes.dart';
import 'package:adel_ehab_trile_a/Widgets/note_widget.dart';
import 'package:adel_ehab_trile_a/providers/note_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notes"),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const Profile()),
            ),
            icon: const Icon(Icons.person),
          ),
        ],
      ),
      body: Consumer<NoteProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            provider.getallnotes();
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      provider.error!,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: provider.getallnotes, 
                      child: const Text("Retry"),
                    ),
                  ],
                ),
              ),
            );
          }
          final notes = provider.note?.result ?? [];
          if (notes.isEmpty) {
            return const Center(child: Text("No notes yet"));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              return NoteWidget(
                title: note.title,
                description: note.description,
                ondelte: () async {
                  try {
                    await provider.deletenote(id: note.id);
                  } catch (error) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(error.toString())),
                    );
                  }
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            builder: (_) => const AddNotesPage(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
