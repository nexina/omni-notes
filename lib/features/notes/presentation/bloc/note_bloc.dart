import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/features/notes/domain/entities/note_entity.dart';
import 'package:omni_notes/features/notes/domain/usecase/notes.dart';
import 'package:omni_notes/features/notes/presentation/bloc/note_event.dart';
import 'package:omni_notes/features/notes/presentation/bloc/note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  NoteBloc({required this.getNotes, required this.saveNotes})
    : super(const NoteState()) {
    on<LoadNotesEvent>((event, emit) => emit(NoteState(notes: getNotes())));
    on<SaveNoteEvent>(_onSave);
    on<DeleteNoteEvent>(
      (event, emit) =>
          _update(emit, state.notes.where((n) => n.id != event.id).toList()),
    );
    on<SearchNotesEvent>(
      (event, emit) => emit(NoteState(notes: state.notes, query: event.query)),
    );
    on<ClearNotesEvent>((event, emit) => _update(emit, const []));
  }

  final GetNotes getNotes;
  final SaveNotes saveNotes;

  void _onSave(SaveNoteEvent event, Emitter<NoteState> emit) {
    final nextId = state.notes.fold(
      0,
      (max, n) => n.id >= max ? n.id + 1 : max,
    );
    _update(emit, [
      for (final note in state.notes)
        note.id == event.id
            ? note.copyWith(title: event.title, content: event.content)
            : note,
      if (event.id == null)
        Note(
          id: nextId,
          title: event.title,
          content: event.content,
          date: DateTime.now(),
        ),
    ]);
  }

  void _update(Emitter<NoteState> emit, List<Note> notes) {
    saveNotes(notes);
    emit(NoteState(notes: notes, query: state.query));
  }
}
