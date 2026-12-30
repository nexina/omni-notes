import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:omni_notes/features/main/presentation/page/mainpage.dart';
import 'package:omni_notes/features/notes/domain/entities/note_entity.dart';
import 'package:omni_notes/features/notes/presentation/page/editor.dart';
import 'package:omni_notes/features/settings/presentation/page/settings.dart';

class AppRouter {
  static const String setting = '/setting';
  static const String editor = '/editor';

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const MainPage()),
      GoRoute(path: setting, builder: (context, state) => const SettingsPage()),
      GoRoute(
        path: editor,
        builder: (context, state) => EditorPage(note: state.extra as Note?),
      ),
    ],
  );

  static void openSettings(BuildContext context) => context.push(setting);

  /// Opens [note] for editing, or a blank note.
  static void openEditor(BuildContext context, [Note? note]) =>
      context.push(editor, extra: note);
}
