import 'package:flutter/material.dart';
import 'package:traders_talk/widgets/styled_text.dart';

import '../constants/constants.dart';

class CustomListTile extends StatelessWidget {
  final double width;
  final String titleText;
  final Widget? trailingIcon;
  final Widget? leading;
  final Widget? subTitle;
  final double? contentPadding;
  final Color tileColor;
  final Function()? onTap;

  const CustomListTile({
    this.trailingIcon,
    super.key,
    this.subTitle,
    required this.width,
    required this.titleText,
    this.contentPadding = 0.0,
    this.tileColor = const Color(0xffF3F6F9),
    this.leading,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: width * 0.8,
      child: ListTile(
        onTap: onTap,
        dense: true,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        tileColor: tileColor,
        contentPadding: EdgeInsets.all(contentPadding!),
        leading: leading,
        subtitle: subTitle,
        title: StyledText(
          maxlines: 2,
          maxWidth: width * 0.5,
          color: primaryTextBlackColor,
          text: titleText,
          fontWeight: FontWeight.w500,
          fontSize: 16,
        ),
        trailing: trailingIcon,
      ),
    );
  }
}
