import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_state.dart';

/// The blurred background image behind every screen.
class BackgroundBuilder extends StatelessWidget {
  const BackgroundBuilder({
    super.key,
    required this.child,
    this.overlay = const Color(0x80242424),
  });

  final Widget child;
  final Color overlay;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, state) => Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: state.backgroundImage.startsWith('assets/')
                ? AssetImage(state.backgroundImage)
                : FileImage(File(state.backgroundImage)) as ImageProvider,
            fit: BoxFit.cover,
          ),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: ColoredBox(color: overlay, child: child),
        ),
      ),
    );
  }
}
