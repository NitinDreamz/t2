import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:traders_talk/main.dart';
import 'package:traders_talk/routes/app_routes.dart';
import 'package:traders_talk/widgets/widgets.dart';
import '../constants/constants.dart';
import '../util/assets.dart';

Widget homeScreenCallerCard({
  bool isUserScreen = false,
  required int memberId,
  required String name,
  required String image,
  required String language,
  required String stateName,
}) {
  return CustomInkWell(
    onTap: () {
      BuildContext? context = navigatorKey.currentState?.context;
      if (context != null) {
        Navigator.pushNamed(
          context,
          AppRoutes.callScreen,
          arguments: [memberId, name, language, stateName, image],
        );
      }
    },
    child: Column(
      spacing: 5,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          children: [
            Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: primaryButtonColor,
                border: Border.all(color: primaryButtonColor, width: 1.5),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(29.50),
                  topRight: Radius.circular(29.50),
                  bottomLeft: Radius.circular(29.50),
                  bottomRight: isUserScreen
                      ? Radius.circular(29.50)
                      : Radius.circular(0),
                ),
              ),
              width: 53,
              height: 53,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: CachedNetworkImage(
                  fit: BoxFit.cover,
                  imageUrl: image,
                  width: 55,
                  height: 55,
                  errorWidget: (context, url, error) {
                    return Icon(Icons.error);
                  },
                  placeholder: (context, url) {
                    return Container(
                      width: 28,
                      alignment: Alignment.center,
                      child: customProgressIndicator(visible: true),
                    );
                  },
                ),
              ),
            ),
            if (isUserScreen)
              Positioned(
                right: -3,
                top: -3,
                child: Image.asset(Assets.star, width: 25, height: 25),
              ),
          ],
        ),
        Visibility(
          replacement: StyledText(
            text: name,
            fontWeight: FontWeight.w500,
            fontSize: 13,
            color: primaryTextBlackColor,
          ),
          visible: !isUserScreen,
          child: Container(
            decoration: ShapeDecoration(
              color: primaryContainerColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
              ),
              shadows: [
                BoxShadow(
                  color: Color(0x23000000),
                  blurRadius: 4,
                  offset: Offset(0, 4),
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Row(
              spacing: 3,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                StyledText(
                  maxlines: 1,
                  text: name,
                  fontWeight: FontWeight.w300,
                  fontSize: 10,
                  color: primaryTextBlackColor,
                ),
                // StyledText(
                //   text: "😍",
                //   fontWeight: FontWeight.w300,
                //   fontSize: 10,
                //   color: primaryTextBlackColor,
                // ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
