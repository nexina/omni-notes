import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/core/services/notification_service.dart';
import 'package:omni_notes/features/reminder/domain/entities/reminder_entity.dart';
import 'package:omni_notes/features/reminder/domain/usecase/reminders.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_event.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_state.dart';

class ReminderBloc extends Bloc<ReminderEvent, ReminderState> {
  ReminderBloc({
    required this.getReminders,
    required this.saveReminders,
    required this.notifier,
  }) : super(const ReminderState()) {
    on<LoadRemindersEvent>(_onLoad);
    on<AddReminderEvent>(_onAdd);
    on<RenameReminderEvent>(_onRename);
    on<EnableReminderEvent>(_onEnable);
    on<DisableReminderEvent>(_onDisable);
    on<DeleteReminderEvent>(_onDelete);
    on<SearchRemindersEvent>(
      (event, emit) =>
          emit(ReminderState(reminders: state.reminders, query: event.query)),
    );
    on<ClearRemindersEvent>(_onClear);
    on<CheckDueRemindersEvent>((event, emit) {
      final checked = _expire(state.reminders, event.now ?? DateTime.now());
      if (checked != null) _update(emit, checked);
    });
  }

  final GetReminders getReminders;
  final SaveReminders saveReminders;
  final ReminderNotifier notifier;

  final Map<int, Timer> _edits = {};
  Timer? _ticker;
  Future<void> _queue = Future.value();

  void _onLoad(LoadRemindersEvent event, Emitter<ReminderState> emit) {
    final saved = getReminders();
    // Where the OS schedules, it has already delivered anything now overdue.
    // Elsewhere _expire() shows the reminders missed while we were closed.
    final reminders = _expire(saved, DateTime.now()) ?? saved;
    reminders.where((r) => r.active).forEach(_arm);
    // A short poll stays correct across suspend, unlike one long Timer.
    _ticker ??= Timer.periodic(
      const Duration(seconds: 5),
      (_) => add(const CheckDueRemindersEvent()),
    );
    _update(emit, reminders);
  }

  void _onAdd(AddReminderEvent event, Emitter<ReminderState> emit) {
    final id = state.reminders.fold(0, (max, r) => r.id > max ? r.id : max) + 1;
    final reminder = Reminder(id: id, time: event.time);
    _run(notifier.requestPermission);
    _arm(reminder);
    _update(emit, [...state.reminders, reminder]);
  }

  void _onRename(RenameReminderEvent event, Emitter<ReminderState> emit) {
    _change(emit, event.id, (old) {
      final renamed = old.copyWith(title: event.title);
      // Reschedule once typing pauses rather than on every keystroke.
      _edits[old.id]?.cancel();
      if (renamed.active) {
        _edits[old.id] = Timer(
          const Duration(milliseconds: 500),
          () => _arm(renamed),
        );
      }
      return renamed;
    });
  }

  void _onEnable(EnableReminderEvent event, Emitter<ReminderState> emit) {
    _change(emit, event.id, (old) {
      final enabled = old.copyWith(time: event.time, active: true);
      _run(notifier.requestPermission);
      _arm(enabled);
      return enabled;
    });
  }

  void _onDisable(DisableReminderEvent event, Emitter<ReminderState> emit) {
    _change(emit, event.id, (old) {
      _disarm(old.id);
      return old.copyWith(active: false);
    });
  }

  void _onDelete(DeleteReminderEvent event, Emitter<ReminderState> emit) {
    _disarm(event.id);
    _update(emit, state.reminders.where((r) => r.id != event.id).toList());
  }

  void _onClear(ClearRemindersEvent event, Emitter<ReminderState> emit) {
    for (final reminder in state.reminders) {
      _disarm(reminder.id);
    }
    _update(emit, const []);
  }

  /// Turns off reminders due at [now]. Returns null if there were none.
  List<Reminder>? _expire(List<Reminder> reminders, DateTime now) {
    bool due(Reminder r) => r.active && !r.time.isAfter(now);
    if (!reminders.any(due)) return null;
    if (!notifier.canSchedule) {
      for (final r in reminders.where(due)) {
        _run(() => notifier.showNow(r.id, r.notificationTitle));
      }
    }
    return [for (final r in reminders) due(r) ? r.copyWith(active: false) : r];
  }

  void _change(
    Emitter<ReminderState> emit,
    int id,
    Reminder Function(Reminder old) change,
  ) {
    _update(emit, [
      for (final r in state.reminders) r.id == id ? change(r) : r,
    ]);
  }

  void _update(Emitter<ReminderState> emit, List<Reminder> reminders) {
    saveReminders(reminders);
    emit(ReminderState(reminders: reminders, query: state.query));
  }

  void _arm(Reminder r) =>
      _run(() => notifier.schedule(r.id, r.notificationTitle, r.time));

  void _disarm(int id) {
    _edits.remove(id)?.cancel();
    _run(() => notifier.cancel(id));
  }

  /// Runs platform calls in order, so a cancel cannot overtake a schedule.
  void _run(Future<void> Function() action) {
    _queue = _queue.then((_) => action()).catchError((Object e) {
      debugPrint('Notification error: $e');
    });
  }

  @override
  Future<void> close() {
    _ticker?.cancel();
    for (final timer in _edits.values) {
      timer.cancel();
    }
    return super.close();
  }
}
