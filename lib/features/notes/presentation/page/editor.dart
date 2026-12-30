import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/core/config/resources.dart';
import 'package:omni_notes/features/common/widget/background_builder.dart';
import 'package:omni_notes/features/notes/domain/entities/note_entity.dart';
import 'package:omni_notes/features/notes/presentation/bloc/note_bloc.dart';
import 'package:omni_notes/features/notes/presentation/bloc/note_event.dart';
import 'package:omni_notes/features/notes/presentation/widget/editor_header.dart';

class EditorPage extends StatefulWidget {
  const EditorPage({super.key, this.note});

  /// Null when writing a new note.
  final Note? note;

  @override
  State<EditorPage> createState() => _EditorPageState();
}

class _EditorPageState extends State<EditorPage> {
  late final _title = TextEditingController(text: widget.note?.title);
  late final _content = TextEditingController(text: widget.note?.content);
  late final _date = widget.note?.date ?? DateTime.now();
  late NoteBloc _bloc;
  late ScaffoldMessengerState _messenger;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _bloc = context.read<NoteBloc>();
    _messenger = ScaffoldMessenger.of(context);
  }

  @override
  void dispose() {
    _title.dispose();
    _content.dispose();
    super.dispose();
  }

  /// Runs however the page is left, including the system back button.
  void _save() {
    if (_content.text.isEmpty) {
      _messenger.showSnackBar(
        const SnackBar(
          backgroundColor: Resources.secondaryBackgroundColor,
          content: Text(
            'Note has not been saved',
            style: TextStyle(fontFamily: 'Inria Sans'),
          ),
        ),
      );
      return;
    }
    _bloc.add(
      SaveNoteEvent(
        id: widget.note?.id,
        title: _title.text.isEmpty ? 'New Note' : _title.text,
        content: _content.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) _save();
      },
      child: Scaffold(
        body: BackgroundBuilder(
          overlay: const Color.fromARGB(163, 20, 20, 20),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                EditorHeader(controller: _title, date: _date),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: TextField(
                      controller: _content,
                      keyboardType: TextInputType.multiline,
                      maxLines: null,
                      decoration: const InputDecoration(
                        hintText: 'Write your thoughts...',
                        hintStyle: TextStyle(
                          color: Color.fromARGB(150, 173, 173, 173),
                          fontFamily: 'Inria Sans',
                        ),
                        border: InputBorder.none,
                      ),
                      style: const TextStyle(
                        color: Resources.primaryTextColor,
                        fontSize: 15,
                        fontFamily: 'Inria Sans',
                      ),
                      cursorColor: const Color.fromARGB(255, 79, 79, 79),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
