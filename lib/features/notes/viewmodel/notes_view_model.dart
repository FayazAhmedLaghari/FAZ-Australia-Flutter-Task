import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tasks/constants/app_constants.dart';
import '../../../data model/note_model.dart';
import '../../../data model/repositories/notes_repository.dart';

class NotesViewModel extends StateNotifier<NotesState> {
  final NotesRepository _repository;
  Note? _lastDeletedNote;

  NotesViewModel(this._repository) : super(NotesState.initial()) {
    loadNotes();
  }

  Future<void> loadNotes() async {
    state = state.copyWith(isLoading: true);
    try {
      final notes = await _repository.getNotes();
      state = state.copyWith(
        notes: notes,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: AppConstants.loadNotesError,
      );
    }
  }

  Future<void> addNote(String title, String description) async {
    if (title.trim().isEmpty) {
      state = state.copyWith(error: AppConstants.emptyTitleError);
      return;
    }

    final newNote = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      description: description.trim(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    try {
      await _repository.addNote(newNote);
      final notes = await _repository.getNotes();
      state = state.copyWith(
        notes: notes,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(error: AppConstants.addNoteError);
    }
  }

  Future<void> updateNote(Note note, String title, String description) async {
    if (title.trim().isEmpty) {
      state = state.copyWith(error: AppConstants.emptyTitleError);
      return;
    }

    final updatedNote = note.copyWith(
      title: title.trim(),
      description: description.trim(),
      updatedAt: DateTime.now(),
    );

    try {
      await _repository.updateNote(updatedNote);
      final notes = await _repository.getNotes();
      state = state.copyWith(
        notes: notes,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(error: AppConstants.updateNoteError);
    }
  }

  Future<void> deleteNote(String id) async {
    try {
      final noteToDelete = state.notes.firstWhere((note) => note.id == id);
      _lastDeletedNote = noteToDelete;

      await _repository.deleteNote(id);
      final notes = await _repository.getNotes();

      state = state.copyWith(
        notes: notes,
        showUndo: true,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(error: AppConstants.deleteNoteError);
    }
  }

  Future<void> undoDelete() async {
    if (_lastDeletedNote != null) {
      try {
        await _repository.addNote(_lastDeletedNote!);
        final notes = await _repository.getNotes();
        state = state.copyWith(
          notes: notes,
          showUndo: false,
          error: null,
        );
        _lastDeletedNote = null;
      } catch (e) {
        state = state.copyWith(error: 'Failed to undo delete');
      }
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  void hideUndo() {
    state = state.copyWith(showUndo: false);
  }
}

class NotesState {
  final List<Note> notes;
  final bool isLoading;
  final String? error;
  final bool showUndo;

  NotesState({
    required this.notes,
    required this.isLoading,
    this.error,
    required this.showUndo,
  });

  NotesState.initial()
      : notes = [],
        isLoading = false,
        error = null,
        showUndo = false;

  NotesState copyWith({
    List<Note>? notes,
    bool? isLoading,
    String? error,
    bool? showUndo,
  }) {
    return NotesState(
      notes: notes ?? this.notes,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      showUndo: showUndo ?? this.showUndo,
    );
  }
}

final notesViewModelProvider =
    StateNotifierProvider<NotesViewModel, NotesState>(
  (ref) {
    final repository = NotesRepository();
    return NotesViewModel(repository);
  },
);
