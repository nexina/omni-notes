sealed class NoteEvent {
  const NoteEvent();
}

class LoadNotesEvent extends NoteEvent {
  const LoadNotesEvent();
}

/// Adds a note, or updates the one with [id].
class SaveNoteEvent extends NoteEvent {
  const SaveNoteEvent({this.id, required this.title, required this.content});

  final int? id;
  final String title;
  final String content;
}

class DeleteNoteEvent extends NoteEvent {
  const DeleteNoteEvent(this.id);

  final int id;
}

class SearchNotesEvent extends NoteEvent {
  const SearchNotesEvent(this.query);

  final String query;
}

class ClearNotesEvent extends NoteEvent {
  const ClearNotesEvent();
}
