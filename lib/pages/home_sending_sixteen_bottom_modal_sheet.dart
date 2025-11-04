import 'package:flutter/material.dart';
import '../providers/device_dimensions.dart';

import 'package:provider/provider.dart';

/// bottom modal sheet for 'Pay with Card' Page, 'Cancel Payment Page & Others
class HomeSendingSixteen extends StatelessWidget{

  HomeSendingSixteen({
    this.title = 'Payment complete',
    this.subtitleConstantTextOne = 'A payment of ',

    ///* updateContent: make calculated value..
    this.cardLastFourDigits = '\$1000 ',
    this.subtitleConstantTextTwo = 'has been made. It shall mature in the '
        'recipient account after a couple of days.',
    this.titleFontColor = const Color(0xFF000000),
    this.imageAddressString = 'assets/images/home_sending_sixteen/sent_symbol.png',
    this.isShowCheckImage = true,
    this.isShowExtraWidgetOne = false,
    this.extraWidgetOne = const Text('')
  });

  final String title;
  final String subtitleConstantTextOne;
  final String cardLastFourDigits;
  final String subtitleConstantTextTwo;
  final Color titleFontColor;
  final String imageAddressString;
  final bool isShowCheckImage;
  final bool isShowExtraWidgetOne;
  final Widget extraWidgetOne;

  /// as is
  double heightOfDeviceScreen = 0;
  double widthOfDeviceScreen = 0;

  /// padding to apply to this screen | page
  double paddingLeftAndRight = 0;

  /// height to apply to button
  double heightToApplyToButton = 0;

  /// ratio to apply for elements (in order) when calculating each element's
  /// margin top. source : design v1
  double marginTopRatioForPaymentComplete = 0.045566502;
  double marginTopRatioForPaymentCompleteSubMessage = 0.049261084;
  double marginTopRatioForSentSymbol = 0.036009852;


  /// margin to apply to each element (in order)
  double marginTopForPaymentComplete = 0;
  double marginTopForPaymentCompleteSubMessage = 0;
  double marginTopForSentSymbol = 0;

  /// checker for whether or not the width & height of the user's device screen
  /// have been retrieved | gotten
  bool hasGottenWidthAndHeightOfDeviceScreen = false;

  ///* optimizeCode: to avoid multi-runs
  /// retrieve the width and height of device calculate padding tops & other
  /// ratios
  void _getWidthAndHeightOfDeviceScreenAndCalcMarginTopsAndOtherRatios(context){
    DeviceDimensions deviceDimensionsProvider =
    Provider.of<DeviceDimensions>(context, listen: false);


    /// retrieve width and height of the user's device screen
    heightOfDeviceScreen = deviceDimensionsProvider.getHeightOfTheDeviceScreen();
    widthOfDeviceScreen = deviceDimensionsProvider.getWidthOfTheDeviceScreen();

    /// calculate margin-top to apply to each element (in order)

    marginTopForPaymentComplete
    = marginTopRatioForPaymentComplete * heightOfDeviceScreen;

    marginTopForPaymentCompleteSubMessage
    = marginTopRatioForPaymentCompleteSubMessage * heightOfDeviceScreen;

    marginTopForSentSymbol =
        marginTopRatioForSentSymbol * heightOfDeviceScreen;

    /// extra(s): retrieve padding left and right
    paddingLeftAndRight =
        deviceDimensionsProvider.getPaddingLeftAndRightForAllPages();


    /// set that width and height of user's device screen and other variables as
    /// in the above have been retrieved or set
    hasGottenWidthAndHeightOfDeviceScreen = true;

  }

  @override
  Widget build(BuildContext context){

    ///* optimizeCode: to avoid multi-run of build method
    if(hasGottenWidthAndHeightOfDeviceScreen == false){
      print("getting getting width and height of user's device screen");
      print('current value of hasGottenWidthAndHeightOfDeviceScreen: $hasGottenWidthAndHeightOfDeviceScreen');
      _getWidthAndHeightOfDeviceScreenAndCalcMarginTopsAndOtherRatios(context);
      print('current value of hasGottenWidthAndHeightOfDeviceScreen ii : $hasGottenWidthAndHeightOfDeviceScreen');

    }

    print('marginTopRatioForCreateAccount: $marginTopRatioForPaymentComplete');
    print('heightOfDeviceScreen: $heightOfDeviceScreen');

    return GestureDetector(
      ///* futureImplement: Navigator.of(context).pushNamed(*pageToBeLoadedAfterPaymentIsCompleted*)
        onTap: () => Navigator.pop(context),
        child: Scaffold(
          appBar: null,
          backgroundColor: Colors.white,
          body: Container(
            padding: EdgeInsets.symmetric(horizontal: paddingLeftAndRight),
            child: Column(
                children: [

                  /// Title
                  Container(
                      margin: EdgeInsets.only(
                          top: marginTopForPaymentComplete
                      ),
                      // alignment: Alignment.centerLeft,
                      // width: double.infinity,
                      // color: Colors.black,
                      child: Text(
                        title,
                        style: TextStyle(
                          color: titleFontColor,
                          fontFamily: 'SF-Pro',
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                        softWrap: true,
                      )
                  ),

                  /// Sub title
                  Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: marginTopForPaymentCompleteSubMessage),
                    // alignment: Alignment.centerLeft,
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: TextStyle(
                          // height: 1.5,
                          color: Color(0xFF737373),
                          fontSize: 13,
                          fontWeight: FontWeight.w300,
                        ),
                        children: [

                          /// constant text one
                            TextSpan(
                              text: subtitleConstantTextOne,
                            ),

                          ///* futureImplement: amount sent (variable)
                          /// variable text one
                            TextSpan(
                                text: cardLastFourDigits,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600
                                )
                            ),

                          /// constant text two
                            TextSpan(
                                text: subtitleConstantTextTwo
                            )
                          ]
                      ),

                    ),
                  ),

                  if(isShowCheckImage)
                    CheckImageWidget(
                        imageAddressString: imageAddressString,
                        marginTopForSentSymbol: marginTopForSentSymbol
                    ),

                  if(isShowExtraWidgetOne) extraWidgetOne

                ]
            )
          ),
        )
    );

  }
}

class CheckImageWidget extends StatelessWidget {
  const CheckImageWidget({
    Key? key,
    required this.marginTopForSentSymbol,
    required this.imageAddressString
  }) : super(key: key);

  final double marginTopForSentSymbol;
  final String imageAddressString;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
          top: marginTopForSentSymbol
      ),
      child: Image.asset(
          imageAddressString
      ),
    );
  }
}