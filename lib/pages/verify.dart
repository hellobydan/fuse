import 'package:flutter/material.dart';
import '../providers/device_dimensions.dart';

import 'package:provider/provider.dart';

import '../widgets/generic/blue_themed_button_customizableColor.dart';

class Verify extends StatelessWidget{

  /// as is
  double heightOfDeviceScreen = 0;
  double widthOfDeviceScreen = 0;

  /// padding to apply to this screen | page
  double paddingLeftAndRight = 0;
  double heightToApplyToButton = 0;

  /// height of verify image
  double heightOfVerifyImage = 0;

  /// ratio to apply for elements (in order) when calculating each element's
  /// margin top. source : design v1
  double marginTopRatioForVerifyImage = 0.240147783;
  double marginTopRatioForVerifyYourAccount = 0.062807882;
  double marginTopRatioForVerifyYourAccountSubMessage = 0.02955665;
  double marginTopRatioForCancelButton = 0.092364532;

  /// ratio to apply when calculating the height of 'getting started' button
  /// source: design v1
  double heightOfButtonsRatio = 0.068965517;

  /// ratio to apply when calculating the height of 'verify image'
  /// source : design v1
  double heightOfVerifyImageRatio = 0.086419753;

  /// margin to apply for each element (in order)
  double marginTopForVerifyImage = 0;
  double marginTopForWelcomeToVerifyYourAccount = 0;
  double marginTopForWelcomeToVerifyYourAccountSubMessage = 0;
  double marginTopForCancelButton = 0;

  /// ratio to apply to elements (chronologically) when calculating width of
  /// 'verify' image
  double widthRatioVerifyImage = 0;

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
    marginTopForVerifyImage = marginTopRatioForVerifyImage * heightOfDeviceScreen;

    marginTopForWelcomeToVerifyYourAccount
    = marginTopRatioForVerifyYourAccount * heightOfDeviceScreen;

    marginTopForWelcomeToVerifyYourAccountSubMessage
    = marginTopRatioForVerifyYourAccountSubMessage * heightOfDeviceScreen;
    print('marginTopForWelcomeToFuseSubMessage: $marginTopForWelcomeToVerifyYourAccountSubMessage');

    marginTopForCancelButton
    = marginTopRatioForCancelButton * heightOfDeviceScreen;

    /// extra(s): retrieve padding left and right
    paddingLeftAndRight =
        deviceDimensionsProvider.getPaddingLeftAndRightForAllPages();

    heightToApplyToButton = heightOfButtonsRatio * heightOfDeviceScreen;

    /// height of verify image
    heightOfVerifyImage = heightOfVerifyImageRatio * heightOfDeviceScreen;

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

    print('marginTopRatioForVerifyImage: $marginTopRatioForVerifyImage');
    print('heightOfDeviceScreen: $heightOfDeviceScreen');
    print('marginTopForVerifyImage: $marginTopForVerifyImage');

    return Scaffold(
        appBar: null,
        backgroundColor: Color(0xFFFFFFFF),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: paddingLeftAndRight),
          child: Column(
              children: [

                ///* optimizeCode: to make sure that image (logo) below
                /// covers multiple smartphone type..
                /// verify image
                Container(
                    // color: Colors.black,
                    // width: double.infinity,
                    margin: EdgeInsets.only(top: marginTopForVerifyImage),
                    alignment: Alignment.center,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Image.asset(
                      'assets/images/verify/verify_image.png',
                      /// make responsive
                      width: 165,

                    )
                ),

                /// Verify Your Account Message
                Container(
                    margin: EdgeInsets.only(top: marginTopForWelcomeToVerifyYourAccount),
                    alignment: Alignment.center,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Text(
                      'Verify Your Account',
                      style: TextStyle(
                        fontFamily: 'SF-Pro',
                        fontWeight: FontWeight.w400,
                        fontSize: 21,
                      ),
                      softWrap: true,
                    )
                ),

                /// Verify Your Account SubMessage
                Container(
                  margin: EdgeInsets.only(top: marginTopForWelcomeToVerifyYourAccountSubMessage),
                  alignment: Alignment.center,
                  child: Text(
                    'Confirm that you are real',
                    style: TextStyle(
                      fontFamily: 'SF-Pro',
                      fontWeight: FontWeight.w100,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),

                ),

                /// 'Cancel' button
                FullWidthBlueThemedButtonCustomizable(
                    onPressedFunc: () => {},
                    buttonText: 'GET STARTED',
                    heightToApplyToButton: heightToApplyToButton,
                    marginTopToApplyToButton: marginTopForCancelButton,
                ),

              ]
          ),
        )
    );

  }
}

































