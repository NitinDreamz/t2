
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/routes/app_routes.dart';
import '../../bloc/AuthBloc/auth_bloc.dart';
import '../../bloc/AuthBloc/auth_state.dart';
import '../../constants/constants.dart';
import '../../util/assets.dart';
import '../../widgets/widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;

    return SafeArea(
      child: Scaffold(
        backgroundColor: primaryBackgroundColor,
        appBar: AppBar(
          backgroundColor: primaryBackgroundColor,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.navigate_before_sharp,
              color: primaryTextBlackColor,
            ),
          ),
        ),
        body: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            final user = state.user!;
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Stack(
                children: [
                  Container(
                    alignment: Alignment.bottomCenter,
                    height: height,
                    width: width,
                    child: Container(
                      width: width,
                      height: height * 0.70,
                      clipBehavior: Clip.hardEdge,
                      decoration: ShapeDecoration(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        color: primaryContainerColor,
                        shadows: [
                          BoxShadow(
                            color: Color(0x2B000000),
                            blurRadius: 3.90,
                            offset: Offset(0, 4),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(
                          right: 24.0,
                          left: 24.0,
                          top: 40.0,
                          bottom: 8.0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 20.0,
                                bottom: 5,
                              ),
                              child: StyledText(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                maxlines: 1,
                                textAlign: TextAlign.center,
                                maxWidth: width * 0.78,
                                text: user.displayName!,
                              ),
                            ),
                            if (user.address != null)
                              Row(
                                spacing: 5,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  StyledText(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    maxlines: 2,
                                    textAlign: TextAlign.center,
                                    maxWidth: width * 0.75,
                                    text: user.address!,
                                  ),
                                ],
                              ),
                            if (user.mood != null && user.mood!.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 5.0,
                                  bottom: 10,
                                ),
                                child: CachedNetworkImage(
                                  fit: BoxFit.cover,
                                  width: 45,
                                  height: 45,
                                  errorWidget: (context, url, error) =>
                                      Icon(Icons.error),
                                  imageUrl: user.mood!,
                                  placeholder: (context, url) {
                                    return Container(
                                      width: width * 0.28,
                                      alignment: Alignment.center,
                                      child: customProgressIndicator(
                                        visible: true,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 5.0,
                                bottom: 5,
                              ),
                              child: Row(
                                spacing: 5,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    Assets.chatIcon,
                                    height: 20,
                                    width: 20,
                                  ),
                                  StyledText(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    maxlines: 1,
                                    textAlign: TextAlign.center,
                                    maxWidth: width * 0.78,
                                    text: user.languages!,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Container(
                                decoration: ShapeDecoration(
                                  color: textFiledBackgroundColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                  shadows: [
                                    BoxShadow(
                                      color: Color(0x2B000000),
                                      blurRadius: 3.90,
                                      offset: Offset(0, 4),
                                      spreadRadius: 0,
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10.0,
                                  ),
                                  child: CustomListTile(
                                    onTap: () {
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.accountScreen,
                                      );
                                    },
                                    width: width,
                                    titleText: "My Account",
                                    tileColor: textFiledBackgroundColor,
                                    trailingIcon: Icon(
                                      Icons.arrow_forward_sharp,
                                      color: Colors.black,
                                    ),
                                    leading: Icon(
                                      Icons.person,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: CustomInkWell(
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.changeMoodScreen,
                                  );
                                },
                                child: Container(
                                  decoration: ShapeDecoration(
                                    color: textFiledBackgroundColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(99),
                                    ),
                                    shadows: [
                                      BoxShadow(
                                        color: Color(0x2B000000),
                                        blurRadius: 3.90,
                                        offset: Offset(0, 4),
                                        spreadRadius: 0,
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10.0,
                                    ),
                                    child: CustomListTile(
                                      width: width,
                                      titleText: "Change Mood",
                                      tileColor: textFiledBackgroundColor,
                                      trailingIcon: Icon(
                                        Icons.arrow_forward_sharp,
                                        color: Colors.black,
                                      ),
                                      leading: Icon(
                                        Icons.emoji_emotions,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Container(
                                decoration: ShapeDecoration(
                                  color: textFiledBackgroundColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                  shadows: [
                                    BoxShadow(
                                      color: Color(0x2B000000),
                                      blurRadius: 3.90,
                                      offset: Offset(0, 4),
                                      spreadRadius: 0,
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10.0,
                                  ),
                                  child: CustomListTile(
                                    onTap: () {
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.settingScreen,
                                      );
                                    },
                                    width: width,
                                    titleText: "Setting",
                                    tileColor: textFiledBackgroundColor,
                                    trailingIcon: Icon(
                                      Icons.arrow_forward_sharp,
                                      color: Colors.black,
                                    ),
                                    leading: Icon(
                                      Icons.settings,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 50,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RoundedBorderContainer(
                          containerWidth: 100,
                          containerHeight: 100,
                          borderRadius: 99,
                          borderColor: primaryButtonColor,
                          borderWidth: 2,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(99),
                            child: CachedNetworkImage(
                              imageUrl: user.profilePicture!,
                              fit: BoxFit.contain,
                              width: 100,
                              height: 100,
                              placeholder: (context, url) {
                                return Container(
                                  width: width * 0.28,
                                  alignment: Alignment.center,
                                  child: customProgressIndicator(visible: true),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
