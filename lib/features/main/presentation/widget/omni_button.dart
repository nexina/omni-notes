import 'package:flutter/material.dart';
import 'package:omni_notes/core/config/resources.dart';
import 'package:omni_notes/core/router/app_router.dart';

/// Opens the settings page.
class OmniButton extends StatelessWidget {
  const OmniButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => AppRouter.openSettings(context),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 30),
      ),
      child: const Text(
        'O M N I',
        style: TextStyle(
          fontSize: 15,
          color: Resources.primaryTextColor,
          fontFamily: 'Inria Sans',
        ),
      ),
    );
  }
}
