import 'package:omni_notes/features/notes/domain/entities/note_entity.dart';

abstract class NoteRepository {
  List<Note> getNotes();
  Future<void> saveNotes(List<Note> notes);
}
