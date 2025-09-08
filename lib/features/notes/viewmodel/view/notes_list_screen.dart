import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tasks/constants/app_constants.dart';
import 'package:flutter_tasks/constants/utils/extensions.dart';
import 'package:flutter_tasks/data%20model/note_model.dart';
import 'package:flutter_tasks/features/widgets/empty_notes.dart';
import '../../../widgets/note_card.dart';
import '../notes_view_model.dart';
import 'add_edit_note_screen.dart';

class NotesListScreen extends ConsumerStatefulWidget {
  const NotesListScreen({super.key});

  @override
  ConsumerState<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends ConsumerState<NotesListScreen> {
  @override
  void initState() {
    super.initState();
    // Clear any errors when the screen is first loaded
    Future.delayed(Duration.zero, () {
      ref.read(notesViewModelProvider.notifier).clearError();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(notesViewModelProvider);
    final viewModel = ref.read(notesViewModelProvider.notifier);

    // Show undo snackbar when a note is deleted
    if (state.showUndo) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.showSnackBar(
          AppConstants.noteDeleted,
          actionLabel: AppConstants.undo,
          onAction: () => viewModel.undoDelete(),
        );
        viewModel.hideUndo();
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppConstants.notesTitle,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: context.colorScheme.onSurface,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.sort),
            onPressed: () {},
            tooltip: 'Sort notes',
          ),
        ],
      ),
      body: _buildBody(state, viewModel, context),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToAddEditScreen(context),
        child: const Icon(Icons.add),
        tooltip: 'Add new note',
      ),
    );
  }

  Widget _buildBody(
      NotesState state, NotesViewModel viewModel, BuildContext context) {
    if (state.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state.notes.isEmpty) {
      return EmptyNotes(onAddNote: () => _navigateToAddEditScreen(context));
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.9,
        ),
        itemCount: state.notes.length,
        itemBuilder: (context, index) {
          final note = state.notes[index];
          return NoteCard(
            note: note,
            onTap: () => _navigateToEditScreen(context, note),
            onDelete: () => _showDeleteDialog(context, note, viewModel),
          );
        },
      ),
    );
  }

  void _navigateToAddEditScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddEditNoteScreen(),
      ),
    ).then((_) {
      // Refresh notes when returning from add/edit screen
      ref.read(notesViewModelProvider.notifier).loadNotes();
    });
  }

  void _navigateToEditScreen(BuildContext context, Note note) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditNoteScreen(note: note),
      ),
    ).then((_) {
      // Refresh notes when returning from edit screen
      ref.read(notesViewModelProvider.notifier).loadNotes();
    });
  }

  void _showDeleteDialog(
      BuildContext context, Note note, NotesViewModel viewModel) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Note'),
          content: Text('Are you sure you want to delete "${note.title}"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                viewModel.deleteNote(note.id);
                Navigator.of(context).pop();
              },
              style: FilledButton.styleFrom(
                backgroundColor: context.colorScheme.error,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}
