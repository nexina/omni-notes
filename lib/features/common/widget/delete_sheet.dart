import 'package:flutter/material.dart';

/// The long-press menu of a list item.
void showDeleteSheet(
  BuildContext context, {
  required VoidCallback onDelete,
  List<Widget> extra = const [],
}) {
  showModalBottomSheet(
    context: context,
    builder: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...extra,
        ListTile(
          leading: const Icon(Icons.delete),
          title: const Text('Delete'),
          onTap: () {
            Navigator.pop(context);
            onDelete();
          },
        ),
      ],
    ),
  );
}
