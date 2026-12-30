import 'package:omni_notes/features/notes/data/datasource/local/note_local_datasource.dart';
import 'package:omni_notes/features/notes/domain/entities/note_entity.dart';
import 'package:omni_notes/features/notes/domain/repositories/note_repository.dart';

class NoteRepositoryImpl implements NoteRepository {
  NoteRepositoryImpl({required this.localDataSource});

  final NoteLocalDataSource localDataSource;

  @override
  List<Note> getNotes() => localDataSource.getNotes();

  @override
  Future<void> saveNotes(List<Note> notes) => localDataSource.saveNotes(notes);
}
