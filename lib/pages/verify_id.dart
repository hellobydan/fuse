import 'package:flutter/material.dart';
import '../providers/device_dimensions.dart';

import 'package:provider/provider.dart';

import '../widgets/generic/blue_themed_button_customizableColor.dart';
import '../widgets/more/custom_list_tile.dart';

class VerifyID extends StatelessWidget{

  /// as is
  double heightOfDeviceScreen = 0;
  double widthOfDeviceScreen = 0;

  /// padding to apply to this screen | page
  double paddingLeftAndRight = 0;
  double heightToApplyToButton = 0;

  /// height of list tiles
  double heightOfListTile = 0;

  /// ratio to apply for elements (in order) when calculating each element's
  /// margin top. source : design v1
  double marginTopRatioForVerificationByIDTitle = 0.113300493;
  double marginTopRatioForFrontOfIDListTile = 0.045566502;
  double marginTopRatioForBackOfIDListTile = 0.024630542;
  double marginTopRatioForSelfieListTile = 0.024630542;
  double marginTopRatioForSubmitButton = 0.240147783;
  double marginTopRatioForCancelButton = 0.049261084
  ;

  /// ratio to apply when calculating the height of 'getting started' button
  /// source: design v1
  double heightOfButtonsRatio = 0.068965517;

  /// ratio to apply when calculating the height of list tiles
  double heightOfListTileRatio = 0.09729064;

  /// margin to apply for each element (in order)
  double marginTopForVerificationByIDTitle = 0;
  double marginTopForFrontOfIDListTile = 0;
  double marginTopForBackOfIDListTile = 0;
  double marginTopForSelfieListTile = 0;
  double marginTopForSubmitButton = 0;
  double marginTopForCancelButton = 0;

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
    marginTopForVerificationByIDTitle = marginTopRatioForVerificationByIDTitle * heightOfDeviceScreen;

    marginTopForFrontOfIDListTile
    = marginTopRatioForFrontOfIDListTile * heightOfDeviceScreen;

    marginTopForBackOfIDListTile =
    marginTopRatioForBackOfIDListTile * heightOfDeviceScreen;

    marginTopForSelfieListTile
    = marginTopRatioForSelfieListTile * heightOfDeviceScreen;
    print('marginTopFormarginTopForSelfieListTile: $marginTopForSelfieListTile');

    marginTopForSubmitButton =
        marginTopRatioForSubmitButton * heightOfDeviceScreen;

    marginTopForCancelButton
    = marginTopRatioForCancelButton * heightOfDeviceScreen;


    /// extra(s): retrieve padding left and right
    paddingLeftAndRight =
        deviceDimensionsProvider.getPaddingLeftAndRightForAllPages();

    heightToApplyToButton = heightOfButtonsRatio * heightOfDeviceScreen;

    /// height of list tiles
    heightOfListTile = heightOfListTileRatio * heightOfDeviceScreen;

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

    print('marginTopRatioForVerificationByIDTitle: $marginTopRatioForVerificationByIDTitle');
    print('heightOfDeviceScreen: $heightOfDeviceScreen');
    print('marginTopForVerificationByIDTitle: $marginTopForVerificationByIDTitle');

    return Scaffold(
        appBar: null,
        backgroundColor: Color(0xFFF9F9F9),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: paddingLeftAndRight),
          child: Column(
              children: [

                /// 'Verification By ID' Title
                Container(
                    // color: Colors.black,
                    width: double.infinity,
                    margin: EdgeInsets.only(top: marginTopForVerificationByIDTitle),
                    alignment: Alignment.centerLeft,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Text(
                      'Verification By ID',
                      style: TextStyle(
                        fontFamily: 'SF-Pro',
                        fontWeight: FontWeight.w500,
                        fontSize: 21,
                      ),
                      softWrap: true,
                    )
                ),

                /// Column of List Tiles
                Column(
                  children: [

                    /// 'Front of the ID' ListTile

                    CustomListTile(
                      heightOfListTile: heightOfListTile,
                      marginTop: marginTopForFrontOfIDListTile,
                      title: Text(
                          'Front of the ID',
                          style: TextStyle(
                              fontSize: 14
                          )
                      ),
                      trailing: IconButton(
                        onPressed: () => {},
                        icon: Icon(Icons.keyboard_arrow_right),
                      ),
                    ),

                    CustomListTile(
                      heightOfListTile: heightOfListTile,
                      marginTop: marginTopForBackOfIDListTile,
                      title: Text(
                          'Back of the ID',
                          style: TextStyle(
                              fontSize: 14
                          )
                      ),
                      trailing: IconButton(
                        onPressed: () => {},
                        icon: Icon(Icons.keyboard_arrow_right),
                      ),
                    ),

                    CustomListTile(
                      heightOfListTile: heightOfListTile,
                      marginTop: marginTopForSelfieListTile,
                      title: Text(
                          'Selfie to verify',
                          style: TextStyle(
                              fontSize: 14
                          )
                      ),
                      trailing: IconButton(
                        onPressed: () => {},
                        icon: Icon(Icons.keyboard_arrow_right),
                      ),
                    ),

                  ],
                ),

                /// 'Submit' Button
                FullWidthBlueThemedButtonCustomizable(
                  onPressedFunc: () => {},
                  buttonText: 'SUBMIT',
                  heightToApplyToButton: heightToApplyToButton,
                  marginTopToApplyToButton: marginTopForSubmitButton,
                ),

                /// 'Cancel' Button
                Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: marginTopForCancelButton),
                    child: Text(
                      'Cancel',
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