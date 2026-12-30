import 'package:flutter/material.dart';

/// Asks for a date and time. Returns null if cancelled or not in the future.
Future<DateTime?> pickReminderTime(
  BuildContext context,
  DateTime initial,
) async {
  // Otherwise the keyboard reopens on the last edited title afterwards.
  FocusManager.instance.primaryFocus?.unfocus();
  final now = DateTime.now();
  final start = initial.isAfter(now) ? initial : now;
  final date = await showDatePicker(
    context: context,
    initialDate: start,
    firstDate: now,
    lastDate: DateTime(now.year + 10),
  );
  if (date == null || !context.mounted) return null;
  final time = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.fromDateTime(start),
  );
  if (time == null || !context.mounted) return null;
  final picked = DateTime(
    date.year,
    date.month,
    date.day,
    time.hour,
    time.minute,
  );
  if (!picked.isAfter(DateTime.now())) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Pick a time in the future')));
    return null;
  }
  return picked;
}
