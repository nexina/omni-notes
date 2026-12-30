class Reminder {
  const Reminder({
    required this.id,
    this.title = '',
    required this.time,
    this.active = true,
  });

  /// Also the notification id, so it is saved.
  final int id;
  final String title;
  final DateTime time;
  final bool active;

  String get notificationTitle => title.isEmpty ? 'New Reminder' : title;

  Reminder copyWith({String? title, DateTime? time, bool? active}) => Reminder(
    id: id,
    title: title ?? this.title,
    time: time ?? this.time,
    active: active ?? this.active,
  );
}
