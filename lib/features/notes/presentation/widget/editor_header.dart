import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EditorHeader extends StatelessWidget {
  const EditorHeader({super.key, required this.controller, required this.date});

  final TextEditingController controller;
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.arrow_back),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: controller,
                    showCursor: false,
                    maxLines: 1,
                    autofocus: true,
                    decoration: const InputDecoration(
                      hintText: 'New Note',
                      hintStyle: TextStyle(
                        color: Color.fromARGB(255, 166, 166, 166),
                        fontFamily: 'Inria Sans',
                      ),
                      border: InputBorder.none,
                      isCollapsed: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 2),
                    ),
                    style: const TextStyle(
                      fontSize: 17,
                      fontFamily: 'Inria Sans',
                    ),
                  ),
                  Text(
                    DateFormat('dd MMMM yyyy, hh:mm a').format(date),
                    style: const TextStyle(fontSize: 10),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
