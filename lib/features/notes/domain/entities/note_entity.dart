class Note {
  const Note({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
  });

  /// Identifies the note while the app runs. Not saved.
  final int id;
  final String title;
  final String content;
  final DateTime date;

  Note copyWith({String? title, String? content}) => Note(
    id: id,
    title: title ?? this.title,
    content: content ?? this.content,
    date: date,
  );
}
