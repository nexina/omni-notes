import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/core/config/resources.dart';
import 'package:omni_notes/features/main/presentation/page/mainpage.dart';
import 'package:omni_notes/features/main/presentation/widget/omni_button.dart';
import 'package:omni_notes/features/main/presentation/widget/panel.dart';
import 'package:omni_notes/features/notes/presentation/page/notes.dart';
import 'package:omni_notes/features/reminder/presentation/page/reminder.dart';
import 'package:omni_notes/features/settings/domain/entities/settings_entity.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_event.dart';
import 'package:omni_notes/features/todolist/presentation/page/todolist.dart';

/// Notes on the left, tasks above reminders on the right. The notes can be
/// dragged wider or narrower, and dragging the tasks taller than leaves room
/// for the reminders moves those to a third column.
class MainPageDesktop extends StatefulWidget {
  const MainPageDesktop({super.key});

  @override
  State<MainPageDesktop> createState() => _MainPageDesktopState();
}

class _MainPageDesktopState extends State<MainPageDesktop> {
  static const _gap = 20.0;

  /// The shortest a section can be made by dragging.
  static const _minHeight = 150.0;

  /// The narrowest the notes, and the tasks or reminders, can be dragged.
  static const _minNotesWidth = 200.0;
  static const _minColumnWidth = 260.0;

  /// The most of the width the notes can take.
  static const _maxNotesShare = .65;

  /// The narrowest area that fits three columns.
  static const _minThreeColumnWidth = 900.0;

  /// The divider positions while one is being dragged, and otherwise null.
  Dividers? _moving;

  Dividers get _dividers =>
      _moving ?? context.read<SettingsBloc>().state.dividers;

  /// Where a divider has been dragged to, which may be past its limits.
  double _dragged = 0;

  /// The width of the notes, out of [width] split into [columns].
  double _notesWidth(double width, int columns) {
    final share = _dividers.notesShare;
    if (share == null) return (width - (columns - 1) * _gap) / columns;
    final widest = min(
      _maxNotesShare * width,
      width - (columns - 1) * (_gap + _minColumnWidth),
    );
    return max(_minNotesWidth, min(share * width, widest));
  }

  void _move({double? notesShare, double? tasksShare}) => setState(() {
    final from = _dividers;
    _moving = Dividers(
      notesShare: notesShare ?? from.notesShare,
      tasksShare: tasksShare ?? from.tasksShare,
    );
  });

  void _dragWidth(double dx, double width, int columns) {
    _dragged += dx;
    _move(notesShare: _dragged / width);
    // Kept within the limits, so it stays put when the window is resized.
    _move(notesShare: _notesWidth(width, columns) / width);
  }

  void _dragHeight(double dy, Size area) {
    _dragged += dy;
    final highest = max(_minHeight, area.height - _gap - _minHeight);
    _move(
      tasksShare: _dragged > highest && area.width >= _minThreeColumnWidth
          ? 1
          : _dragged.clamp(_minHeight, highest) / area.height,
    );
  }

  void _saveDividers() {
    final moved = _moving;
    if (moved == null) return;
    context.read<SettingsBloc>().add(MoveDividersEvent(moved));
    _moving = null;
  }

  Widget _section(
    BuildContext context,
    Section section,
    String title,
    String icon,
    Widget list,
  ) {
    return Panel(
      child: Column(
        children: [
          Expanded(child: list),
          SizedBox(
            height: 60,
            child: Row(
              children: [
                const SizedBox(width: 20),
                Image.asset(icon, width: 15, height: 15),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Resources.tertiaryTextColor,
                      fontFamily: 'Inria Sans',
                    ),
                  ),
                ),
                SizedBox(
                  width: 60,
                  child: IconButton(
                    onPressed: () => createItem(context, section),
                    icon: const Icon(
                      Icons.add,
                      size: 30,
                      color: Resources.primaryLineColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _layout(BuildContext context, Size area, List<Widget> sections) {
    final Size(:width, :height) = area;
    final three = _dividers.tasksShare == 1 && width >= _minThreeColumnWidth;
    final columns = three ? 3 : 2;
    final notesWidth = _notesWidth(width, columns);
    // The tasks, and the reminders when beside them, share the rest equally.
    final column = (width - notesWidth - (columns - 1) * _gap) / (columns - 1);
    final right = notesWidth + _gap;
    // In three columns the divider stays under the tasks, to drag back up.
    final tasksHeight = three
        ? height - _gap
        : min(
            _dividers.tasksShare * height,
            max(_minHeight, height - _gap - _minHeight),
          );
    final rects = [
      Rect.fromLTWH(0, 0, notesWidth, height),
      Rect.fromLTWH(right, 0, column, tasksHeight),
      three
          ? Rect.fromLTWH(right + column + _gap, 0, column, height)
          : Rect.fromLTRB(right, tasksHeight + _gap, width, height),
    ];

    // A stack keeps each section's state when the arrangement changes.
    return Stack(
      children: [
        for (final (index, rect) in rects.indexed)
          Positioned.fromRect(rect: rect, child: sections[index]),
        Positioned.fromRect(
          rect: Rect.fromLTWH(notesWidth, 0, _gap, height),
          child: _Handle(
            key: const Key('notesDivider'),
            axis: Axis.horizontal,
            onStart: () => _dragged = notesWidth,
            onUpdate: (delta) => _dragWidth(delta, width, columns),
            onEnd: _saveDividers,
          ),
        ),
        Positioned.fromRect(
          rect: Rect.fromLTWH(right, tasksHeight, column, _gap),
          child: _Handle(
            key: const Key('tasksDivider'),
            axis: Axis.vertical,
            onStart: () => _dragged = three ? height : tasksHeight,
            onUpdate: (delta) => _dragHeight(delta, area),
            onEnd: _saveDividers,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Lays out again when the saved positions load or are cleared.
    context.watch<SettingsBloc>();
    final sections = [
      _section(
        context,
        Section.notes,
        'Notes',
        'assets/icons/Notes.png',
        const NotesPage(),
      ),
      _section(
        context,
        Section.tasks,
        'To Do List',
        'assets/icons/ToDoList.png',
        const ToDoListPage(),
      ),
      _section(
        context,
        Section.reminders,
        'Reminders',
        'assets/icons/Reminder.png',
        const ReminderPage(),
      ),
    ];
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: LayoutBuilder(
              builder: (context, constraints) =>
                  _layout(context, constraints.biggest, sections),
            ),
          ),
        ),
        const Padding(padding: EdgeInsets.only(bottom: 8), child: OmniButton()),
      ],
    );
  }
}

/// A short bar in the gap between sections, dragged along [axis].
class _Handle extends StatelessWidget {
  const _Handle({
    super.key,
    required this.axis,
    required this.onStart,
    required this.onUpdate,
    required this.onEnd,
  });

  final Axis axis;
  final VoidCallback onStart;
  final ValueChanged<double> onUpdate;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final sideways = axis == Axis.horizontal;
    return MouseRegion(
      cursor: sideways
          ? SystemMouseCursors.resizeColumn
          : SystemMouseCursors.resizeRow,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onHorizontalDragStart: sideways ? (_) => onStart() : null,
        onHorizontalDragUpdate: sideways ? (d) => onUpdate(d.delta.dx) : null,
        onHorizontalDragEnd: sideways ? (_) => onEnd() : null,
        onVerticalDragEnd: sideways ? null : (_) => onEnd(),
        onVerticalDragStart: sideways ? null : (_) => onStart(),
        onVerticalDragUpdate: sideways ? null : (d) => onUpdate(d.delta.dy),
        child: Center(
          child: Container(
            width: sideways ? 3 : 40,
            height: sideways ? 40 : 3,
            color: Resources.primaryLineColor,
          ),
        ),
      ),
    );
  }
}
