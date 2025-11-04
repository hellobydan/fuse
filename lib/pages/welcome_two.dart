import 'package:flutter/material.dart';
import '../providers/device_dimensions.dart';

import 'package:provider/provider.dart';

import '../widgets/generic/blue_themed_button_customizableColor.dart';

class WelcomeTwo extends StatelessWidget{

  /// as is
  double heightOfDeviceScreen = 0;
  double widthOfDeviceScreen = 0;

  /// padding to apply to this screen | page
  double paddingLeftAndRight = 0;

  double heightToApplyToButton = 0;

  /// ratio to apply for elements (in order) when calculating each element's
  /// margin top. source : design v1
  double marginTopRatioForDonationHeartImage = 0.206896552;
  double marginTopRatioForRewardingDonations = 0.049261084;
  double marginTopRatioForRewardingDonationsSubMessage = 0.02955665;
  double marginTopRatioForDotDotDot =  0.049261084;
  double marginTopRatioForGettingStartedButton = 0.02955665;
  double marginTopRatioForLoginButton = 0.019704433;

  /// ratio to apply when calculating the height of 'getting started'
  /// and 'login'.. source : design v1
  double heightOfButtonsRatio = 0.068965517;

  /// margin to apply for each element (in order)
  double marginTopForDonationHeartImage = 0;
  double marginTopForRewardingDonations = 0;
  double marginTopForRewardingDonationsSubMessage = 0;
  double marginTopForDotDotDot = 0;
  double marginTopForGettingStartedButton = 0;
  double marginTopForLoginButton = 0;

  /// ratio to apply for elements (chronologically) when calculating width of
  double widthRatioTransferImage = 0;
  double widthRatioDotDotDot = 0;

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
    marginTopForDonationHeartImage = marginTopRatioForDonationHeartImage * heightOfDeviceScreen;

    marginTopForRewardingDonations
    = marginTopRatioForRewardingDonations * heightOfDeviceScreen;

    marginTopForRewardingDonationsSubMessage
    = marginTopRatioForRewardingDonationsSubMessage * heightOfDeviceScreen;
    print('marginTopForWelcomeToFuseSubMessage: $marginTopForRewardingDonationsSubMessage');

    marginTopForDotDotDot = marginTopRatioForDotDotDot * heightOfDeviceScreen;

    marginTopForGettingStartedButton
    = marginTopRatioForGettingStartedButton * heightOfDeviceScreen;

    marginTopForLoginButton
    = marginTopRatioForLoginButton * heightOfDeviceScreen;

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

    print('marginTopRatioForTransferImage: $marginTopRatioForDonationHeartImage');
    print('heightOfDeviceScreen: $heightOfDeviceScreen');
    print('marginTopForTransferImage: $marginTopForDonationHeartImage');

    return Scaffold(
        appBar: null,
        backgroundColor: Color(0xFFFFFFFF),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: paddingLeftAndRight),
          child: Column(
              children: [

                ///* optimizeCode: to make sure that donation heart image below
                /// covers multiple smartphone type..
                /// Transfer image
                Container(
                    margin: EdgeInsets.only(top: marginTopForDonationHeartImage),
                    alignment: Alignment.center,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Image.asset(
                      'assets/images/welcome_two/donation_heart.png',
                    )
                ),

                /// 'Rewarding Donations' Message
                Container(
                    margin: EdgeInsets.only(top: marginTopForRewardingDonations),
                    alignment: Alignment.center,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Text(
                      'Rewarding Donations',
                      style: TextStyle(
                        fontFamily: 'SF-Pro',
                        fontWeight: FontWeight.w400,
                        fontSize: 21,
                      ),
                      softWrap: true,
                    )
                ),

                /// 'Rewarding Donations' SubMessage
                Container(
                  margin: EdgeInsets.only(top: marginTopForRewardingDonationsSubMessage),
                  alignment: Alignment.center,
                  child: Text(
                    'Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy.',
                    style: TextStyle(
                      fontFamily: 'SF-Pro',
                      fontWeight: FontWeight.w100,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),

                ),

                /// Dot Dot Dot
                Container(
                    margin: EdgeInsets.only(top: marginTopForDotDotDot),
                    alignment: Alignment.center,
                    // width: double.infinity,
                    // color: Colors.black,
                    ///* optimizeCode: to make sure that image (logo) below
                    /// covers multiple smartphone type..
                    child: Image.asset(
                        'assets/images/welcome_one/dotdotdot.png'
                    )
                ),

                /// 'Get Started' button
                FullWidthBlueThemedButtonCustomizable(
                    buttonText: 'GET STARTED',
                    heightToApplyToButton: heightToApplyToButton,
                    marginTopToApplyToButton: marginTopForGettingStartedButton
                ),

                /// 'LOGIN' button
                FullWidthBlueThemedButtonCustomizable(
                  buttonText: 'LOGIN',
                  buttonTextColor: Color(0xFF2F80FF),
                  heightToApplyToButton: heightToApplyToButton,
                  marginTopToApplyToButton: marginTopForLoginButton,
                  borderColor: Color(0xFFECECEC),
                  linearGradientLeftColor: Colors.transparent,
                  linearGradientRightColor: Colors.transparent,
                )

              ]
          ),
        )
    );

  }
}

