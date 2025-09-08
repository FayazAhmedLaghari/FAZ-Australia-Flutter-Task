import 'dart:convert';
import 'package:flutter_tasks/constants/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../note_model.dart';

class NotesRepository {
  Future<List<Note>> getNotes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final notesJson = prefs.getStringList(AppConstants.notesKey) ?? [];

      return notesJson.map((json) {
        final map = jsonDecode(json);
        return Note.fromMap(map);
      }).toList();
    } catch (e) {
      throw Exception(AppConstants.loadNotesError);
    }
  }

  Future<void> saveNotes(List<Note> notes) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final notesJson = notes.map((note) => jsonEncode(note.toMap())).toList();
      await prefs.setStringList(AppConstants.notesKey, notesJson);
    } catch (e) {
      throw Exception('Failed to save notes');
    }
  }

  Future<void> addNote(Note note) async {
    try {
      final notes = await getNotes();
      notes.add(note);
      await saveNotes(notes);
    } catch (e) {
      throw Exception(AppConstants.addNoteError);
    }
  }

  Future<void> updateNote(Note updatedNote) async {
    try {
      final notes = await getNotes();
      final index = notes.indexWhere((note) => note.id == updatedNote.id);
      if (index != -1) {
        notes[index] = updatedNote;
        await saveNotes(notes);
      }
    } catch (e) {
      throw Exception(AppConstants.updateNoteError);
    }
  }

  Future<void> deleteNote(String id) async {
    try {
      final notes = await getNotes();
      notes.removeWhere((note) => note.id == id);
      await saveNotes(notes);
    } catch (e) {
      throw Exception(AppConstants.deleteNoteError);
    }
  }
}
