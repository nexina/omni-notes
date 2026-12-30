import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/core/router/app_router.dart';
import 'package:omni_notes/features/common/widget/searchable_list.dart';
import 'package:omni_notes/features/notes/presentation/bloc/note_bloc.dart';
import 'package:omni_notes/features/notes/presentation/bloc/note_event.dart';
import 'package:omni_notes/features/notes/presentation/bloc/note_state.dart';
import 'package:omni_notes/features/notes/presentation/widget/note_item.dart';

class NotesPage extends StatelessWidget {
  const NotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<NoteBloc>();
    return BlocBuilder<NoteBloc, NoteState>(
      builder: (context, state) => SearchableList(
        query: state.query,
        onSearch: (query) => bloc.add(SearchNotesEvent(query)),
        total: state.notes.length,
        emptyText: 'No Notes',
        itemCount: state.visible.length,
        itemBuilder: (context, index) {
          final note = state.visible[index];
          return NoteItem(
            key: ValueKey(note.id),
            note: note,
            onTap: () => AppRouter.openEditor(context, note),
            onDelete: () => bloc.add(DeleteNoteEvent(note.id)),
          );
        },
      ),
    );
  }
}
