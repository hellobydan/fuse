import 'package:flutter/material.dart';
import '../providers/device_dimensions.dart';

import 'package:provider/provider.dart';

import '../widgets/generic/blue_themed_button_customizableColor.dart';
import '../widgets/more/container_with_decoration_customizable.dart';
import '../widgets/more/text_field_custom.dart';

class OnBoardingTwo extends StatelessWidget{

  /// as is
  double heightOfDeviceScreen = 0;
  double widthOfDeviceScreen = 0;

  /// padding to apply to this screen | page
  double paddingLeftAndRight = 0;

  /// height to apply to button
  double heightToApplyToButton = 0;


  /// ratio to apply for elements (in order) when calculating each element's
  /// margin top. source : design v1
  double marginTopRatioForCreateAccount = 0.120689655;
  double marginTopRatioForCreateAccountSubMessage = 0.024630542;
  double marginTopRatioForEmailTextField = 0.030788177;
  double marginTopRatioForPasswordTextField = 0.030788177;
  double marginTopRatioForLoginButton = 0.038793103;
  double marginTopRatioForForgotPassword = 0.192118227;
  double marginTopRatioForCreateAnAccount = 0.373152709;


  /// ratio to apply when calculating the height of 'getting started' button
  /// .. source : design v1
  double ratioHeightOfButtons = 0.068965517;


  /// margin to apply to each element (in order)
  double marginTopForCreateAccount = 0;
  double marginTopForCreateAccountSubMessage = 0;
  double marginTopForEmailTextField = 0;
  double marginTopForPasswordTextField = 0;
  double marginTopForLoginButton = 0;
  double marginTopForForgotPassword = 0;
  double marginTopForCreateAnAccount = 0;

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

    marginTopForCreateAccount
    = marginTopRatioForCreateAccount * heightOfDeviceScreen;

    marginTopForCreateAccountSubMessage
    = marginTopRatioForCreateAccountSubMessage * heightOfDeviceScreen;

    marginTopForEmailTextField =
        marginTopRatioForEmailTextField * heightOfDeviceScreen;

    marginTopForPasswordTextField =
        marginTopRatioForPasswordTextField * heightOfDeviceScreen;

    marginTopForLoginButton =
        marginTopRatioForLoginButton * heightOfDeviceScreen;

    marginTopForForgotPassword =
        marginTopRatioForPasswordTextField * heightOfDeviceScreen;

    marginTopForCreateAnAccount =
        marginTopRatioForCreateAnAccount * heightOfDeviceScreen;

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

    print('marginTopRatioForCreateAccount: $marginTopRatioForCreateAccount');
    print('heightOfDeviceScreen: $heightOfDeviceScreen');

    return Scaffold(
        appBar: null,
        backgroundColor: Color(0xFFFFFFFF),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: paddingLeftAndRight),
          child: Column(
              children: [

                /// 'Welcome Back' Message
                Container(
                    margin: EdgeInsets.only(top: marginTopForCreateAccount),
                    alignment: Alignment.centerLeft,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Text(
                      'Welcome Back',
                      style: TextStyle(
                        fontFamily: 'SF-Pro',
                        fontWeight: FontWeight.w400,
                        fontSize: 24,
                      ),
                      softWrap: true,
                    )
                ),

                /// 'Welcome Back' SubMessage
                Container(
                  margin: EdgeInsets.only(top: marginTopForCreateAccountSubMessage),
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Enter details to access your account.',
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
                          labelText: 'Email or Phone Number'
                      ),

                      ///* futureImplement: saveInput & validator,
                      /// password text field
                      TextFieldCustom(
                          // height: heightOfCurrencySymbolContainer,
                          marginTop: marginTopForPasswordTextField,
                          labelText: 'Password'
                      ),

                    ],
                  ),
                ),

                ///* futureImplement: navigator.of(context),
                /// 'LOGIN' button
                FullWidthBlueThemedButtonCustomizable(
                  buttonText: 'LOGIN',
                  onPressedFunc: () => {},
                  heightToApplyToButton: heightToApplyToButton,
                  marginTopToApplyToButton: marginTopForEmailTextField,
                ),

                /// 'Forgot Password' Text(s)
                Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: marginTopForForgotPassword),
                    child: Text(
                      'Forgot Password',
                      style: TextStyle(
                        color: Color(0xFF021126),
                        fontSize: 13,
                        fontWeight: FontWeight.w100
                      ),
                    )
                ),

                /// 'Create an Account' Text(s)
                // Container(
                //     alignment: Alignment.center,
                //     margin: EdgeInsets.only(
                //         top: marginTopForCreateAnAccount
                //     ),
                //     child: Text(
                //       'Create an Account',
                //       style: TextStyle(
                //           color: Color(0xFF021126),
                //           fontSize: 13,
                //           fontWeight: FontWeight.w100
                //       ),
                //     )
                // )

              ]
          ),
        )
    );

  }
}