/// Where the dividers of the desktop layout were left.
class Dividers {
  const Dividers({this.notesShare, this.tasksShare = .5});

  /// The share of the width taken by the notes. Until it is dragged, null,
  /// the columns are equal.
  final double? notesShare;

  /// The share of the height taken by the tasks. All of it, 1, puts the
  /// reminders in their own column.
  final double tasksShare;
}

class Settings {
  const Settings({
    required this.backgroundImage,
    this.dividers = const Dividers(),
  });

  final Dividers dividers;

  /// An asset path or a file path.
  final String backgroundImage;
}
