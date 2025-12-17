import 'package:flutter/material.dart';
import 'package:traders_talk/util/ui_helper.dart';
import '../../Services/Payment Service/payment_service.dart';
import '../../constants/constants.dart';
import '../../util/assets.dart';
import '../../widgets/widgets.dart';

class PaymentScreen extends StatefulWidget {
  final String amount;
  final String coins;

  const PaymentScreen({super.key, required this.amount, required this.coins});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final PaymentService _paymentService = PaymentService();
  bool _isProcessing = false;

  void _handleRecharge() {
    setState(() {
      _isProcessing = true;
    });
    try {
      _paymentService.initiateRecharge(
        minutes: int.parse(widget.coins),
        amount: double.parse(widget.amount),
        context: context,
        onPaymentSuccess: (paymentId) {
          UiHelper.getMemberDetails();
          UiHelper.getRechargeHistoryList();
          setState(() {
            _isProcessing = false;
          });
          UiHelper.showSnackBar(
            "Payment successful! Your balance will be updated shortly.",
          );
          Navigator.pop(context);
        },
        onPaymentError: (errorMessage) {
          setState(() {
            _isProcessing = false;
          });
          UiHelper.showSnackBar(errorMessage);
          Navigator.pop(context);
        },
      );
    } catch (error) {
      setState(() {
        _isProcessing = false;
      });
      UiHelper.showSnackBar("Payment Failed");
    } finally {
      setState(() {
        _isProcessing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;

    return SafeArea(
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(width, 80),
          child: CustomAppBar(
            isBackButton: true,
            showColor: true,
            color: primaryContainerColor,
          ),
        ),
        backgroundColor: primaryBackgroundColor,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            height: height,
            width: width,
            alignment: Alignment.center,
            child: Container(
              height: height * 0.70,
              width: width,
              decoration: BoxDecoration(
                color: primaryContainerColor,
                borderRadius: BorderRadius.circular(30),
              ),
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 10,
                  children: [
                    Row(
                      spacing: 5,
                      children: [
                        Expanded(
                          flex: 2,
                          child: SizedBox(
                            width: width,
                            child: StyledText(
                              textAlign: TextAlign.center,
                              fontSize: 18,
                              maxlines: 3,
                              fontWeight: FontWeight.w500,
                              text:
                                  "Top up your wallet and keep the conversations going!",
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: SizedBox(
                            height: 100,
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 0,
                                  left: 0,
                                  child: Image.asset(
                                    Assets.coinBag,
                                    width: 70,
                                    height: 70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: textFiledBackgroundColor,
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                      ),
                      height: height * 0.40,
                      width: width,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 10,
                          children: [
                            Image.asset(
                              Assets.coinBag,
                              width: 140,
                              height: 140,
                            ),
                            RoundedBorderContainer(
                              containerHeight: 70,
                              containerWidth: width * 0.5,
                              isShadow: true,
                              backgroundColor: primaryContainerColor,
                              borderRadius: 16,
                              alignment: Alignment.center,
                              child: Row(
                                spacing: 5,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  StyledText(
                                    text: widget.coins,
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: poppinsBoldFont,
                                    lineHeight: 1,
                                    letterSpacing: 0,
                                  ),
                                  Image.asset(Assets.ruppe3Icon, scale: 18),
                                ],
                              ),
                            ),
                            CustomInkWell(
                              splashColor: Colors.grey,
                              onTap: _handleRecharge,
                              borderRadius: 30,
                              child: RoundedBorderContainer(
                                isShadow: false,
                                containerHeight: 49,
                                containerWidth: 180,
                                backgroundColor: primaryButtonColor,
                                borderRadius: 16,
                                alignment: Alignment.center,
                                child: _isProcessing
                                    ? customProgressIndicator(visible: true)
                                    : Row(
                                        spacing: 10,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          StyledText(
                                            textAlign: TextAlign.center,
                                            color: primaryTextBlackColor,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 20,
                                            text: "Pay",
                                          ),
                                          StyledText(
                                            textAlign: TextAlign.center,
                                            text: "₹${widget.amount}",
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
