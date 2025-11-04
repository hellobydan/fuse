import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../providers/device_dimensions.dart';

import 'package:provider/provider.dart';
import 'package:rolling_switch/rolling_switch.dart';

import '../widgets/more/custom_list_tile.dart';

class HomeSendingSix extends StatelessWidget{

  /// as is
  double heightOfDeviceScreen = 0;

  double widthOfDeviceScreen = 0;

  /// padding to apply to this screen | page
  double paddingLeftAndRight = 0;

  /// height to apply to switch list tile
  double heightOfListTile = 0;

  /// ratio to apply for elements (in order) when calculating each element's
  /// margin top. source : design v1
  double marginTopRatioForWhoAreYouSendingToTitle = 0.120689655;
  double marginTopRatioForWhoAreYouSendingToSubMessage = 0.024630542;
  double marginTopRatioForAddNewRecipientListTile = 0.040024631;
  // double marginTopRatioForRecentPeopleListTile = 0;
  // double marginTopRatioForFromContactsSwitchTile = 0;
  // double marginTopRatioForOrganizationSwitchTile = 0;
  // double marginTopRatioForCharitySwitchTile = 0;

  /// ratio to apply when calculating the height of switch list tile
  /// source : design v1
  double ratioHeightOfListTile = 0.099753695;

  /// margin to apply to each element (in order)
  double marginTopForWhoAreYouSendingToTitle = 0;
  double marginTopForWhoAreYouSendingToSubMessage = 0;
  double marginTopForAddNewRecipientListTile = 0;
  // double marginTopForRecentPeopleListTile = 0;
  // double marginTopForFromContactsSwitchTile = 0;
  // double marginTopForOrganizationSwitchTile = 0;
  // double marginTopForCharitySwitchTile = 0;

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

    marginTopForWhoAreYouSendingToTitle =
        marginTopRatioForWhoAreYouSendingToTitle * heightOfDeviceScreen;

    marginTopForWhoAreYouSendingToSubMessage =
        marginTopRatioForWhoAreYouSendingToSubMessage * heightOfDeviceScreen;

    marginTopForAddNewRecipientListTile
    = marginTopRatioForAddNewRecipientListTile * heightOfDeviceScreen;

    // marginTopForRecentPeopleListTile
    // = marginTopRatioForRecentPeopleListTile * heightOfDeviceScreen;
//
    // marginTopForFromContactsSwitchTile =
    //     marginTopRatioForFromContactsSwitchTile * heightOfDeviceScreen;
//
    // marginTopForOrganizationSwitchTile =
    //     marginTopRatioForOrganizationSwitchTile * heightOfDeviceScreen;
//
    // marginTopForCharitySwitchTile =
    //     marginTopRatioForCharitySwitchTile * heightOfDeviceScreen;

    /// extra(s): retrieve padding left and right
    paddingLeftAndRight =
        deviceDimensionsProvider.getPaddingLeftAndRightForAllPages();

    /// HEIGHTS

    /// height to apply to switch list tiles
    heightOfListTile = ratioHeightOfListTile * heightOfDeviceScreen;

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

    print('marginTopRatioForNotificationsTitle: $marginTopRatioForAddNewRecipientListTile');
    print('heightOfDeviceScreen: $heightOfDeviceScreen');


    return Scaffold(
        appBar: null,
        backgroundColor: Color(0xFFFFFFFF),
        body: Container(
          child: Column(
              children: [

                /// 'Who are you sending to?' Message
                Container(
                    margin: EdgeInsets.only(
                      top: marginTopForWhoAreYouSendingToTitle,
                      left: paddingLeftAndRight,
                      right: paddingLeftAndRight),
                    alignment: Alignment.centerLeft,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Text(
                      'Who are you sending to?',
                      style: TextStyle(
                        fontFamily: 'SF-Pro',
                        fontWeight: FontWeight.w400,
                        fontSize: 24,
                      ),
                      softWrap: true,
                    )
                ),

                /// 'Settings' SubMessage
                Container(
                  margin: EdgeInsets.only(
                    top: marginTopForWhoAreYouSendingToSubMessage,
                  ),
                  padding: EdgeInsets.only(
                    left: paddingLeftAndRight,
                    right: paddingLeftAndRight,
                    bottom: marginTopForAddNewRecipientListTile,
                  ),
                  alignment: Alignment.centerLeft,


                  child: Text(
                    'Send Money to a person or organization',
                    style: TextStyle(
                      fontFamily: 'SF-Pro',
                      fontWeight: FontWeight.w100,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),

                ),


                /// Recipient => choices | options
                Column(
                  children: [

                    /// Add New Recipient
                    CustomListTile(
                      paddingLeft: paddingLeftAndRight,
                      paddingRight: paddingLeftAndRight,
                      heightOfListTile: heightOfListTile,
                      isApplyBorderRadius: false,
                      title: Text(
                          'Add New Recipient',
                          style: TextStyle(
                              fontSize: 14
                          )
                      ),
                      trailing: Icon(Icons.keyboard_arrow_right),
                    ),

                    /// Recent People
                    CustomListTile(
                      paddingLeft: paddingLeftAndRight,
                      paddingRight: paddingLeftAndRight,
                      heightOfListTile: heightOfListTile,
                      isApplyBorderRadius: false,
                      title: Text(
                          'Recent People',
                          style: TextStyle(
                              fontSize: 14
                          )
                      ),
                      trailing: Icon(Icons.keyboard_arrow_right),
                    ),

                    /// From Contacts
                    CustomListTile(
                      paddingLeft: paddingLeftAndRight,
                      paddingRight: paddingLeftAndRight,
                      heightOfListTile: heightOfListTile,
                      isApplyBorderRadius: false,
                      title: Text(
                          'From Contacts',
                          style: TextStyle(
                              fontSize: 14
                          )
                      ),
                      trailing: Icon(Icons.keyboard_arrow_right),
                    ),

                    /// Organizations
                    CustomListTile(
                      paddingLeft: paddingLeftAndRight,
                      paddingRight: paddingLeftAndRight,
                      heightOfListTile: heightOfListTile,
                      isApplyBorderRadius: false,
                      title: Text(
                          'Organizations',
                          style: TextStyle(
                              fontSize: 14
                          )
                      ),
                      trailing: Icon(Icons.keyboard_arrow_right),
                    ),

                    /// Charity
                    CustomListTile(
                      paddingLeft: paddingLeftAndRight,
                      paddingRight: paddingLeftAndRight,
                      heightOfListTile: heightOfListTile,
                      isApplyBorderRadius: false,
                      title: Text(
                          'Charity',
                          style: TextStyle(
                              fontSize: 14
                          )
                      ),
                      trailing: Icon(Icons.keyboard_arrow_right),
                    ),

                  ],
                )

              ]
          ),
        )
    );

  }
}
