import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:omni_notes/core/config/resources.dart';
import 'package:omni_notes/features/common/widget/delete_sheet.dart';
import 'package:omni_notes/features/notes/domain/entities/note_entity.dart';

class NoteItem extends StatelessWidget {
  const NoteItem({
    super.key,
    required this.note,
    required this.onTap,
    required this.onDelete,
  });

  final Note note;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  static String _short(String text, int length) =>
      text.length > length ? '${text.substring(0, length)}...' : text;

  Widget _dateLine(String text, double size, Color color, {String? family}) =>
      Text(
        text,
        style: TextStyle(
          fontSize: size,
          fontFamily: family ?? 'Inria Sans',
          color: color,
          letterSpacing: 2,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Resources.primaryLineColor),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: ElevatedButton(
          onPressed: onTap,
          onLongPress: () => showDeleteSheet(context, onDelete: onDelete),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            elevation: 0,
            padding: EdgeInsets.zero,
          ),
          child: Row(
            children: [
              Container(
                width: 70,
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  border: Border(
                    right: BorderSide(color: Resources.primaryLineColor),
                  ),
                ),
                child: Column(
                  children: [
                    _dateLine(
                      DateFormat('dd').format(note.date),
                      25,
                      Resources.primaryTextColor,
                      family: 'Noto Serif Display',
                    ),
                    _dateLine(
                      DateFormat('MMM').format(note.date).toUpperCase(),
                      15,
                      Resources.secondaryTextColor,
                    ),
                    _dateLine(
                      DateFormat('yyyy').format(note.date),
                      12,
                      Resources.tertiaryTextColor,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _short(note.title, 15),
                        style: const TextStyle(
                          color: Resources.primaryTextColor,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Inria Sans',
                        ),
                      ),
                      Text(
                        _short(note.content, 25),
                        style: const TextStyle(
                          color: Resources.secondaryTextColor,
                          fontSize: 12,
                          fontFamily: 'Inria Sans',
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 5),
                              child: Icon(
                                Icons.access_time_outlined,
                                color: Color.fromARGB(255, 182, 182, 182),
                                size: 10,
                              ),
                            ),
                            Text(
                              DateFormat('hh:mm a').format(note.date),
                              style: const TextStyle(
                                color: Resources.tertiaryTextColor,
                                fontSize: 10,
                                fontFamily: 'Inria Sans',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
