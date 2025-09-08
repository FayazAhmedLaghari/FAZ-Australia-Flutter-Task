class AppConstants {
  static const String appName = 'Notes App';
  static const String notesKey = 'notes';
  static const String themeKey = 'theme_preferences';

  // API Constants
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String postsEndpoint = '/posts';
  static const int postsPerPage = 10;

  // Theme Constants
  static const List<Map<String, dynamic>> presetColors = [
    {'name': 'Purple', 'color': 0xFF6750A4},
    {'name': 'Blue', 'color': 0xFF1E6DE8},
    {'name': 'Green', 'color': 0xFF0D8C49},
    {'name': 'Orange', 'color': 0xFFE65C00},
  ];

  // Error messages
  static const String emptyTitleError = 'Title cannot be empty';
  static const String loadNotesError = 'Failed to load notes';
  static const String addNoteError = 'Failed to add note';
  static const String updateNoteError = 'Failed to update note';
  static const String deleteNoteError = 'Failed to delete note';
  static const String loadPostsError = 'Failed to load posts';
  static const String retry = 'Retry';
  static const String loadMore = 'Load more';
  static const String noMorePosts = 'No more posts to load';

  // UI texts
  static const String notesTitle = 'Notes';
  static const String postsTitle = 'Posts';
  static const String settingsTitle = 'Settings';
  static const String addNoteTitle = 'Add Note';
  static const String editNoteTitle = 'Edit Note';
  static const String undo = 'Undo';
  static const String noteDeleted = 'Note deleted';
  static const String noNotesTitle = 'No notes yet';
  static const String noNotesSubtitle = 'Tap + to add your first note';
  static const String noPostsTitle = 'No posts available';
  static const String noPostsSubtitle = 'Check your connection and try again';
  static const String themeSelection = 'Theme Selection';
  static const String darkMode = 'Dark Mode';
  static const String lightMode = 'Light Mode';
  static const String systemDefault = 'System Default';
  static const String chooseColor = 'Choose a color';
}
