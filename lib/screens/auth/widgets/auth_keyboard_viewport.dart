import 'package:flutter/material.dart';

/// Keeps the auth artwork at the full screen size while making the form
/// scrollable in the area above the software keyboard.
class AuthKeyboardViewport extends StatelessWidget {
  const AuthKeyboardViewport({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedPositioned(
    duration: const Duration(milliseconds: 180),
    curve: Curves.easeOut,
    left: 0,
    right: 0,
    top: 0,
    bottom: MediaQuery.viewInsetsOf(context).bottom,
    child: SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: child,
    ),
  );
}
