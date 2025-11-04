import 'package:flutter/material.dart';
import '../providers/device_dimensions.dart';

import 'package:provider/provider.dart';

import '../widgets/generic/blue_themed_button_customizableColor.dart';
import '../widgets/more/container_with_decoration_customizable.dart';
import '../widgets/more/text_field_custom.dart';

class OnBoardingThree extends StatelessWidget{

  /// as is
  double heightOfDeviceScreen = 0;
  double widthOfDeviceScreen = 0;

  /// padding to apply to this screen | page
  double paddingLeftAndRight = 0;

  /// height to apply to button
  double heightToApplyToButton = 0;


  /// ratio to apply for elements (in order) when calculating each element's
  /// margin top. source : design v1
  double marginTopRatioForForgotPassword = 0.120689655;
  double marginTopRatioForForgotPasswordSubMessage = 0.024630542;
  double marginTopRatioForEmailTextField = 0.030788177;
  double marginTopRatioForLoginButton = 0.038793103;
  double marginTopRatioForPhoneNumberInstead = 0.049261084;


  /// ratio to apply when calculating the height of 'getting started' button
  /// .. source : design v1
  double ratioHeightOfButtons = 0.068965517;


  /// margin to apply to each element (in order)
  double marginTopForForgotPassword = 0;
  double marginTopForForgotPasswordSubMessage = 0;
  double marginTopForEmailTextField = 0;
  double marginTopForLoginButton = 0;
  double marginTopForPhoneNumberInstead = 0;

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

    marginTopForForgotPassword
    = marginTopRatioForForgotPassword * heightOfDeviceScreen;

    marginTopForForgotPasswordSubMessage
    = marginTopRatioForForgotPasswordSubMessage * heightOfDeviceScreen;

    marginTopForEmailTextField =
        marginTopRatioForEmailTextField * heightOfDeviceScreen;

    marginTopForLoginButton =
        marginTopRatioForLoginButton * heightOfDeviceScreen;

    marginTopForPhoneNumberInstead =
        marginTopRatioForPhoneNumberInstead * heightOfDeviceScreen;

    /// extra(s): retrieve padding left and right
    paddingLeftAndRight =
        deviceDimensionsProvider.getPaddingLeftAndRightForAllPages();

    /// HEIGHTS
    /// height to apply to the 'Get Started Button'
    heightToApplyToButton = ratioHeightOfButtons * heightOfDeviceScreen;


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

    print('marginTopRatioForCreateAccount: $marginTopRatioForForgotPassword');
    print('heightOfDeviceScreen: $heightOfDeviceScreen');

    return Scaffold(
        appBar: null,
        backgroundColor: Color(0xFFFFFFFF),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: paddingLeftAndRight),
          child: Column(
              children: [

                /// 'Forgot Password' Message
                Container(
                    margin: EdgeInsets.only(top: marginTopForForgotPassword),
                    alignment: Alignment.centerLeft,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Text(
                      'Forgot Password',
                      style: TextStyle(
                        fontFamily: 'SF-Pro',
                        fontWeight: FontWeight.w400,
                        fontSize: 24,
                      ),
                      softWrap: true,
                    )
                ),

                /// 'Forgot Password' SubMessage
                Container(
                  margin: EdgeInsets.only(top: marginTopForForgotPasswordSubMessage),
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Enter the email address that you used to signup',
                    style: TextStyle(
                      fontFamily: 'SF-Pro',
                      fontWeight: FontWeight.w100,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),

                ),

                ///* futureImplement:
                /// 1. GlobalKey, & Focus Node
                /// 2. saveInput correspondence for each text form filed
                /// 3. Validator (correspondence) methods

                Form(
                  child: Column(
                    children: [

                      ///* futureImplement: saveInput & validator
                      /// email address text field
                      TextFieldCustom(
                        // height: ,
                          marginTop: marginTopForEmailTextField,
                          labelText: 'Email Address'
                      ),

                    ],
                  ),
                ),

                ///* futureImplement: navigator.of(context),
                /// 'GET LINK' button
                FullWidthBlueThemedButtonCustomizable(
                  buttonText: 'GET LINK',
                  onPressedFunc: () => {},
                  heightToApplyToButton: heightToApplyToButton,
                  marginTopToApplyToButton: marginTopForEmailTextField,
                ),

                ///* futureImplement: navigator.of(context)
                /// 'Use Phone Number Instead' Text(s)
                Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: marginTopForPhoneNumberInstead),
                    child: Text(
                      'Use Phone Number Instead',
                      style: TextStyle(
                          color: Color(0xFF021126),
                          fontSize: 13,
                          fontWeight: FontWeight.w100
                      ),
                    )
                ),

              ]
          ),
        )
    );

  }
}