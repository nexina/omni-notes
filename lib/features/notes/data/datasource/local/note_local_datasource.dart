import 'package:intl/intl.dart';
import 'package:omni_notes/core/class/list_storage.dart';
import 'package:omni_notes/core/config/constants.dart';
import 'package:omni_notes/features/notes/domain/entities/note_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class NoteLocalDataSource {
  List<Note> getNotes();
  Future<void> saveNotes(List<Note> notes);
}

class NoteLocalDataSourceImpl implements NoteLocalDataSource {
  NoteLocalDataSourceImpl({required SharedPreferences prefs})
    : _storage = ListStorage(prefs, Constants.notesKey);

  final ListStorage _storage;
  static final _format = DateFormat('dd MMMM yyyy, hh:mm a');

  @override
  List<Note> getNotes() => [
    for (final (index, row) in _storage.read().indexed)
      Note(
        id: index,
        title: row[0],
        content: row[1],
        date: _format.parse(row[2]),
      ),
  ];

  @override
  Future<void> saveNotes(List<Note> notes) => _storage.write([
    for (final note in notes)
      [note.title, note.content, _format.format(note.date)],
  ]);
}
