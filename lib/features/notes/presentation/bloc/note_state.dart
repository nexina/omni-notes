import 'package:omni_notes/features/notes/domain/entities/note_entity.dart';

class NoteState {
  const NoteState({this.notes = const [], this.query = ''});

  final List<Note> notes;
  final String query;

  List<Note> get visible => notes
      .where((n) => n.title.toLowerCase().contains(query.toLowerCase()))
      .toList();
}
