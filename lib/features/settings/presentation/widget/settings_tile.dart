import 'package:flutter/material.dart';
import 'package:omni_notes/core/config/resources.dart';

class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = Resources.primaryTextColor,
  });

  final String label;
  final VoidCallback onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: double.infinity,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Resources.secondaryLineColor)),
      ),
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          label,
          style: TextStyle(color: color, fontFamily: 'Inria Sans'),
        ),
      ),
    );
  }
}
