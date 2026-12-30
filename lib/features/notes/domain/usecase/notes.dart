import 'package:omni_notes/features/notes/domain/entities/note_entity.dart';
import 'package:omni_notes/features/notes/domain/repositories/note_repository.dart';

class GetNotes {
  GetNotes(this.repository);

  final NoteRepository repository;

  List<Note> call() => repository.getNotes();
}

class SaveNotes {
  SaveNotes(this.repository);

  final NoteRepository repository;

  Future<void> call(List<Note> notes) => repository.saveNotes(notes);
}
