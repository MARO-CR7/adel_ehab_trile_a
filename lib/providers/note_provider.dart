import 'package:adel_ehab_trile_a/Models/note_model.dart';
import 'package:adel_ehab_trile_a/Services/note_services.dart';
import 'package:flutter/material.dart';

class NoteProvider extends ChangeNotifier {
  NoteList? note;
  bool isLoading = false;
  String? error;

  Future<void> getallnotes() async {
   
       await NoteServices.Getnotes();
      notifyListeners();
  }

  Future<void> addnote({
    required String title,
    required String description,
  }) async {
    await NoteServices.addNote(description: description, title: title);
    await getallnotes();
  }

  Future<void> deletenote({required int id}) async {
    await NoteServices.deletnote(id: id);
    await getallnotes();
  }
}