import 'package:flutter/material.dart';
import '../../providers/device_dimensions.dart';

import 'package:provider/provider.dart';

import '../../widgets/generic/blue_themed_button_customizableColor.dart';

class HomeLinkCardOne extends StatelessWidget{

  /// as is
  double heightOfDeviceScreen = 0;
  double widthOfDeviceScreen = 0;

  /// padding to apply to this screen | page
  double paddingLeftAndRight = 0;

  double heightToApplyToButton = 0;

  /// ratio to apply for elements (in order) when calculating each element's
  /// margin top. source : design v1
  double marginTopRatioForCardInWalletImage = 0.21182266;
  double marginTopRatioForLinkYourCard = 0;
  double marginTopRatioForLinkYourCardSubMessage = 0.02955665;
  double marginTopRatioForGettingStartedButton = 0.092364532;


  /// ratio to apply when calculating the height of 'getting started' button
  /// source : design v1
  double heightOfButtonsRatio = 0.068965517;



  /// margin to apply for each element (in order)
  double marginTopForCardInWalletImage = 0;
  double marginTopForLinkYourCard = 0;
  double marginTopForLinkYourCardSubMessage = 0;
  double marginTopForGettingStartedButton = 0;

  /// ratio to apply for elements (chronologically) when calculating width of
  double widthRatioCardInWalletImage = 0;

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

    /// calculate margin-top to apply for each element (in order)
    marginTopForCardInWalletImage = marginTopRatioForCardInWalletImage * heightOfDeviceScreen;

    marginTopForLinkYourCard
    = marginTopRatioForLinkYourCard * heightOfDeviceScreen;

    marginTopForLinkYourCardSubMessage
    = marginTopRatioForLinkYourCardSubMessage * heightOfDeviceScreen;
    print('marginTopForWelcomeToFuseSubMessage: $marginTopForLinkYourCardSubMessage');

    marginTopForGettingStartedButton
    = marginTopRatioForGettingStartedButton * heightOfDeviceScreen;


    /// extra(s): retrieve padding left and right
    paddingLeftAndRight =
        deviceDimensionsProvider.getPaddingLeftAndRightForAllPages();

    heightToApplyToButton = heightOfButtonsRatio * heightOfDeviceScreen;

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

    print('marginTopRatioForCardInWalletImage: $marginTopRatioForCardInWalletImage');
    print('heightOfDeviceScreen: $heightOfDeviceScreen');
    print('marginTopForCardInWallet: $marginTopForCardInWalletImage');

    return Scaffold(
        appBar: null,
        backgroundColor: Color(0xFFFFFFFF),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: paddingLeftAndRight),
          child: Column(
              children: [

                ///* optimizeCode: to make sure that transfer image (logo) below
                /// covers multiple smartphone type..
                /// Card In Wallet image
                Container(
                    margin: EdgeInsets.only(top: marginTopForCardInWalletImage),
                    alignment: Alignment.center,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Image.asset(
                      'assets/images/home_link_card_one/wallet.png',
                    )
                ),

                /// 'Link Your Card' Message
                Container(
                    margin: EdgeInsets.only(top: marginTopForLinkYourCard),
                    alignment: Alignment.center,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Text(
                      'Link Your Card',
                      style: TextStyle(
                        fontFamily: 'SF-Pro',
                        fontWeight: FontWeight.w400,
                        fontSize: 21,
                      ),
                      softWrap: true,
                    )
                ),

                ///* updateContent
                /// 'Link Your Card' SubMessage
                Container(
                  margin: EdgeInsets.only(top: marginTopForLinkYourCardSubMessage),
                  alignment: Alignment.center,
                  child: Text(
                    'Add a new card',
                    style: TextStyle(
                      fontFamily: 'SF-Pro',
                      fontWeight: FontWeight.w100,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),

                ),

                /// 'Get Started' button
                FullWidthBlueThemedButtonCustomizable(
                    buttonText: 'GET STARTED',
                    heightToApplyToButton: heightToApplyToButton,
                    marginTopToApplyToButton: marginTopForGettingStartedButton
                ),

              ]
          ),
        )
    );

  }
}

