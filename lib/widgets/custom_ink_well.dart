import 'package:flutter/material.dart';

class CustomInkWell extends StatelessWidget {
  final Color? splashColor;
  final double borderRadius;
  final VoidCallback onTap;
  final Widget child;

  const CustomInkWell({
    super.key,
    this.splashColor = Colors.transparent,
    this.borderRadius = 8,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: splashColor,
      borderRadius: BorderRadius.circular(borderRadius),
      child: child,
    );
  }
}
