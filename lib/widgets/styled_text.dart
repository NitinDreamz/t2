import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import '../constants/constants.dart';
import '../util/ui_helper.dart';

class StyledText extends StatelessWidget {
  final String text;
  final int maxlines;
  final double? maxWidth;
  final double? lineHeight;
  final Color? color;
  final TextAlign? textAlign;
  final FontWeight fontWeight;
  final double? letterSpacing;
  final double fontSize;
  final String? fontFamily;

  const StyledText({
    super.key,
    required this.text,
    this.maxlines = 2,
    this.lineHeight,
    this.fontFamily,
    this.maxWidth,
    this.textAlign,
    this.fontWeight = FontWeight.w400,
    this.fontSize = 16,
    this.letterSpacing = 0,
    this.color = primaryTextBlackColor,
  });

  @override
  Widget build(BuildContext context) {
    final scaledFontSize = UiHelper().getResponsiveFontSize(
      context,
      baseFontSize: fontSize,
    );
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth ?? double.infinity),
      child: AutoSizeText(
        softWrap: true,
        minFontSize: 2,
        textAlign: textAlign ?? TextAlign.left,
        text,
        style: TextStyle(
          height: lineHeight,
          fontFamily: fontFamily ?? poppinsFont,
          fontSize: scaledFontSize,
          color: color,
          fontWeight: fontWeight,
          letterSpacing: letterSpacing,
        ),
        maxLines: maxlines,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
