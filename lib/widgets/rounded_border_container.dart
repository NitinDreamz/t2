import 'package:flutter/material.dart';

class RoundedBorderContainer extends StatelessWidget {
  final Alignment? alignment;
  final double borderRadius;
  final double borderWidth;
  final double? containerHeight;
  final double? containerWidth;
  final Color? backgroundColor;
  final Widget child;
  final bool isShadow;
  final Color? borderColor;

  const RoundedBorderContainer({
    super.key,
    this.borderRadius = 8,
    this.borderWidth = 1,
    this.borderColor,
    this.containerHeight,
    this.containerWidth,
    required this.child,
    this.isShadow = false,
    this.alignment,
    this.backgroundColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;
    double width = MediaQuery.sizeOf(context).width;
    return Container(
      decoration: BoxDecoration(
        boxShadow: isShadow
            ? [
                BoxShadow(
                  color: Color(0x2B000000),
                  blurRadius: 3.90,
                  blurStyle: BlurStyle.inner,
                  offset: Offset(0, 4),
                  spreadRadius: 0,
                ),
              ]
            : [],
        borderRadius: BorderRadius.circular(borderRadius),
        color: backgroundColor,
        border: borderColor != null
            ? Border.all(color: borderColor!, width: borderWidth)
            : null,
      ),
      alignment: alignment ?? Alignment.center,
      height: containerHeight ?? height,
      width: containerWidth ?? width,
      child: child,
    );
  }
}
