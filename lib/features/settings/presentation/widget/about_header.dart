import 'package:flutter/material.dart';
import 'package:omni_notes/core/config/resources.dart';
import 'package:omni_notes/core/utililty/utility.dart';

class AboutHeader extends StatelessWidget {
  const AboutHeader({super.key});

  Widget _link(String label, String name) => TextButton(
    onPressed: () => openProjectLink(name),
    child: Text(
      label,
      style: const TextStyle(
        color: Resources.tertiaryTextColor,
        fontFamily: 'Inria Sans',
        fontSize: 10,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: () => Navigator.maybePop(context),
              icon: const Icon(
                Icons.arrow_back_ios_new_sharp,
                color: Resources.primaryLineColor,
                size: 10,
              ),
            ),
          ),
          const Text(
            'Omni Notes',
            style: TextStyle(
              color: Resources.primaryTextColor,
              fontFamily: 'Inria Sans',
              fontSize: 30,
            ),
          ),
          _link('A project of Project Omni', 'project_omni'),
          _link('Made by Rakibul Hasan', 'personal_website'),
        ],
      ),
    );
  }
}
