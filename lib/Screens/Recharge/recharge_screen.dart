import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/Screens/Recharge/recharge_history_screen.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/util/ui_helper.dart';
import '../../constants/constants.dart';
import '../../routes/app_routes.dart';
import '../../util/assets.dart';
import '../../widgets/widgets.dart';

class RechargeScreen extends StatefulWidget {
  const RechargeScreen({super.key});

  @override
  State<RechargeScreen> createState() => _RechargeScreenState();
}

class _RechargeScreenState extends State<RechargeScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _currentIndex = 0;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      UiHelper.getRechargeHistoryList();
      UiHelper.getRechargePacksList();
    });
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          _currentIndex = _tabController.index;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;

    return SafeArea(
      child: Scaffold(
        backgroundColor: primaryBackgroundColor,
        appBar: PreferredSize(
          preferredSize: Size(width, 80),
          child: CustomAppBar(
            isBackButton: false,
            isRechargeOrHistoryScreen: true,
            showColor: false,
            color: primaryBackgroundColor,
          ),
        ),
        body: DefaultTabController(
          length: 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: RoundedBorderContainer(
              alignment: Alignment.bottomCenter,
              containerHeight: height * 0.73,
              containerWidth: width,
              backgroundColor: primaryContainerColor,
              borderRadius: 30,
              child: Column(
                children: [
                  SizedBox(
                    width: width,
                    height: 56,
                    child: AppBar(
                      backgroundColor: Colors.transparent,
                      bottom: TabBar(
                        labelStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                        controller: _tabController,
                        onTap: (value) {
                          _tabController.animateTo(value);
                        },
                        indicatorAnimation: TabIndicatorAnimation.linear,
                        splashBorderRadius: BorderRadius.circular(30),
                        overlayColor: WidgetStatePropertyAll(
                          Colors.transparent,
                        ),
                        indicator: BoxDecoration(),
                        indicatorColor: Colors.transparent,
                        dividerColor: Colors.transparent,
                        labelColor: Colors.black,
                        unselectedLabelColor: unSelectedTextColor,
                        tabs: [
                          Tab(text: "Buy Coins"),
                          Tab(text: "Check History"),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        BlocBuilder<DbHandlerBloc, DbHandlerState>(
                          builder: (context, state) {
                            if (state.rechargePacksModelList != null) {
                              final packsList =
                                  state
                                      .rechargePacksModelList!
                                      .data!
                                      .rechargePackslists ??
                                  [];
                              return GridView.builder(
                                itemCount: packsList.length,
                                padding: EdgeInsets.all(16),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisSpacing: 20,
                                      mainAxisSpacing: 20,
                                      childAspectRatio: 0.89,
                                      crossAxisCount: 2,
                                    ),
                                itemBuilder: (context, index) {
                                  return rechargeAmountContainer(
                                    onTap: () {
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.paymentScreen,
                                        arguments: [
                                          packsList[index].amount.toString(),
                                          packsList[index].minutes.toString(),
                                        ],
                                      );
                                    },
                                    amount: packsList[index].amount.toString(),
                                    coins: packsList[index].minutes.toString(),
                                  );
                                },
                              );
                            } else {
                              return Center(child: CircularProgressIndicator());
                            }
                          },
                        ),
                        rechargeHistoryScreenWidget(width: width),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget rechargeAmountContainer({
    required String amount,
    required String coins,
    required void Function() onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: RoundedBorderContainer(
        isShadow: true,
        borderRadius: 15,
        alignment: Alignment.center,
        backgroundColor: textFiledBackgroundColor,
        child: Column(
          spacing: 5,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RoundedBorderContainer(
              backgroundColor: primaryContainerColor,
              containerWidth: 77,
              containerHeight: 42,
              isShadow: true,
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 5,
                children: [
                  StyledText(
                    text: coins,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    fontFamily: poppinsBoldFont,
                    lineHeight: 1,
                    letterSpacing: 0,
                  ),
                  Image.asset(Assets.coin, scale: 25),
                ],
              ),
            ),
            StyledText(
              textAlign: TextAlign.center,
              text: "Get $coins coins at",
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            StyledText(
              textAlign: TextAlign.center,
              text: "₹$amount",
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
            InkWell(
              onTap: onTap,
              child: RoundedBorderContainer(
                isShadow: true,
                containerHeight: 27,
                containerWidth: 100,
                backgroundColor: primaryButtonColor,
                borderRadius: 30,
                alignment: Alignment.center,
                child: StyledText(
                  textAlign: TextAlign.center,
                  color: primaryTextBlackColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  text: "Recharge",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
