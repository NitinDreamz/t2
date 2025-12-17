import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_event.dart';
import 'package:traders_talk/constants/constants.dart';
import 'package:traders_talk/widgets/custom_ink_well.dart';
import 'package:traders_talk/widgets/rounded_border_container.dart';
import 'package:traders_talk/widgets/styled_text.dart';

import '../../bloc/AuthBloc/auth_state.dart';
import '../../routes/app_routes.dart';
import '../../util/assets.dart';
class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  String? _selectedGender;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    AuthBloc authBloc = context.read<AuthBloc>();
    String mobileNo = authBloc.state.mobileNo!;

    return SafeArea(child: Scaffold(
      backgroundColor: primaryBackgroundColor,
     body: BlocConsumer<AuthBloc,AuthState>(
       listener: (context, state) {
         if(state.status == AuthStatus.genderUpdated){
           Navigator.pushReplacementNamed(context, AppRoutes.registerProfileScreen );
         }
       },
       builder:(context, state) =>  Padding(
         padding: const EdgeInsets.only(right: 16.0,left: 16,top: 8,bottom: 16.0),
         child: Container(
           alignment: Alignment.bottomCenter,
           height: height,
           width: width,
           child: Container(
               width: width ,
               height: height * 0.75 ,
               clipBehavior: Clip.hardEdge,
               decoration: ShapeDecoration(
                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                 color: primaryContainerColor,
                 shadows: [
                   BoxShadow(
                     color: Color(0x2B000000),
                     blurRadius: 3.90,
                     offset: Offset(0, 4),
                     spreadRadius: 0,
                   )
                 ],
               ),
               child: Padding(
                 padding: const EdgeInsets.only(right: 24.0,left: 24.0,top: 24.0,),
                 child: Column(
                   spacing: 24,
                   crossAxisAlignment: CrossAxisAlignment.center,
                   mainAxisAlignment: MainAxisAlignment.start,
                   children: [
                    StyledText(
                      maxWidth: width * 0.7,
                      textAlign: TextAlign.center,
                      text: "Please select your gender",fontSize: 25,fontWeight: FontWeight.w500,color: primaryTextBlackColor,),
                    SizedBox(
                      height: height * 0.2,
                      child: GridView(
                        physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              childAspectRatio: 1.07,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 16,
                              crossAxisCount: 2,),
                          children: [
                            CustomInkWell(
                              borderRadius:30,
                              onTap: () {
                                setState(() {
                                  _selectedGender="Male";
                                });
                              },
                              child: RoundedBorderContainer(
                                  isShadow: true,
                                  backgroundColor: primaryContainerColor,
                                  borderRadius: 30,
                                  borderWidth: 2,
                                  borderColor: _selectedGender=="Male"?primaryButtonColor:null,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Image.asset(Assets.maleIcon,color: primaryButtonColor,height: 70,width: 70,),
                                      StyledText(text: "Male",fontWeight: FontWeight.w600,fontSize: 24,color: primaryTextBlackColor,)
                                    ],
                                  )),
                            ),
                            CustomInkWell(
                              borderRadius:30,
                              onTap: () {
                                setState(() {
                                  _selectedGender="Female";
                                });
                              },
                              child: RoundedBorderContainer(
                                  isShadow: true,
                                  borderWidth: 2,
                                  backgroundColor: primaryContainerColor,
                                  borderRadius: 30,
                                  borderColor: _selectedGender=="Female"?primaryButtonColor:null,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(Assets.femaleIcon,color: primaryButtonColor,height: 70,width: 70,),
                                      StyledText(text: "Female",fontWeight: FontWeight.w600,fontSize: 24,color: primaryTextBlackColor,)
                                    ],
                                  )),
                            )
                          ],
                      ),
                    ),
                     CustomInkWell(
                       borderRadius: 30,
                       onTap: (){
                         if(_selectedGender!=null) {
                           authBloc.add(UpdateGenderEvent(
                               mobileNo: authBloc.state.mobileNo!, gender: _selectedGender!));
                         }
                       },
                       child: RoundedBorderContainer(
                         containerHeight: 50,
                         containerWidth: width * 0.4,
                         backgroundColor: primaryButtonColor,
                         borderRadius: 30,
                         child: StyledText(
                           color: primaryTextBlackColor,
                           fontWeight: FontWeight.w400,
                           fontSize: 20,
                           text: "Save",),),)
                   ],
                 ),
               )
           ),
         ),
       ),
     ),
    ));
  }
}
