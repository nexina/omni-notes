import 'package:flutter/material.dart';
import 'package:omni_notes/core/config/resources.dart';

/// The rounded outline around a list.
class Panel extends StatelessWidget {
  const Panel({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(23),
        border: Border.all(color: Resources.primaryLineColor, width: 2),
      ),
      child: child,
    );
  }
}
