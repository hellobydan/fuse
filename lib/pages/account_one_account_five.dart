import 'package:flutter/material.dart';
import '../providers/device_dimensions.dart';

import 'package:provider/provider.dart';

import '../widgets/generic/blue_themed_button_customizableColor.dart';
import '../widgets/more/custom_list_tile.dart';

/// Profile
class AccountOneAccountFive extends StatelessWidget{

  /// as is
  double heightOfDeviceScreen = 0;
  double widthOfDeviceScreen = 0;

  /// padding to apply to this screen | page
  double paddingLeftAndRight = 0;
  double heightToApplyToButton = 0;

  /// height of list tiles
  double heightOfListTile = 0;

  /// height and width of 'verification status container'
  double heightOfVerificationStatusContainer = 0;
  double widthOfVerificationStatusContainer = 0;

  /// ratio to apply for elements (in order) when calculating each element's
  /// margin top. source : design v1
  double marginTopRatioForUserProfilePicture = 0.13; // 0.082512315;
  double marginTopRatioForUserNameContainer = 0.017241379;
  double marginTopRatioForVerificationStatusContainer = 0.019704433;
  double marginTopRatioForInviteYourFriendsListTile = 0.049261084;
  double marginTopRatioForProfileDetailsListTile = 0.024630542;
  double marginTopRatioForConnectedCardsListTile = 0.024630542;
  double marginTopRatioForSettingsListTile = 0.024630542;
  double marginTopRatioForLogoutButton = 0.051724138;
  double marginTopRatioForBottomNavBar = 0.049261084;

  /// ratio to apply when calculating the height of list tiles
  double heightOfListTileRatio = 0.09729064;

  /// ratio to apply when calculating the height or width of
  /// 'verification status container'
  double heightOfVerificationStatusContainerRatio = 0.025862069;
  double widthOfVerificationStatusContainerRatio = 0.173333333;


  /// margin to apply for each element (in order)
  double marginTopForUserProfilePicture = 0;
  double marginTopForUserNameContainer = 0;
  double marginTopForVerificationStatusContainer = 0;
  double marginTopForInviteYourFriendsListTile = 0;
  double marginTopForProfileDetailsListTile = 0;
  double marginTopForConnectedCardsListTile = 0;
  double marginTopForSettingsListTile = 0;
  double marginTopForLogoutButton = 0;
  double marginTopForButtomNavBar = 0;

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
    marginTopForInviteYourFriendsListTile = marginTopRatioForInviteYourFriendsListTile * heightOfDeviceScreen;

    marginTopForUserProfilePicture
    = marginTopRatioForUserProfilePicture * heightOfDeviceScreen;

    marginTopForUserNameContainer
    = marginTopRatioForUserNameContainer * heightOfDeviceScreen;

    marginTopForVerificationStatusContainer
    = marginTopRatioForVerificationStatusContainer * heightOfDeviceScreen;

    marginTopForProfileDetailsListTile
    = marginTopRatioForProfileDetailsListTile * heightOfDeviceScreen;

    marginTopForConnectedCardsListTile =
        marginTopRatioForConnectedCardsListTile * heightOfDeviceScreen;

    marginTopForSettingsListTile
    = marginTopRatioForSettingsListTile * heightOfDeviceScreen;
    print('marginTopFormarginTopForSelfieListTile: $marginTopForSettingsListTile');

    marginTopForLogoutButton =
        marginTopRatioForLogoutButton * heightOfDeviceScreen;

    marginTopForButtomNavBar
    = marginTopRatioForBottomNavBar * heightOfDeviceScreen;


    /// extra(s): retrieve padding left and right
    paddingLeftAndRight =
        deviceDimensionsProvider.getPaddingLeftAndRightForAllPages();


    /// height of list tiles
    heightOfListTile = heightOfListTileRatio * heightOfDeviceScreen;

    /// height of verification st
    heightOfVerificationStatusContainer =
        heightOfVerificationStatusContainerRatio * heightOfDeviceScreen;

    /// width of verification status Container
    widthOfVerificationStatusContainer =
        widthOfVerificationStatusContainerRatio * widthOfDeviceScreen;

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

    print('marginTopRatioForInviteYourFriendsListTile: $marginTopRatioForInviteYourFriendsListTile');
    print('heightOfDeviceScreen: $heightOfDeviceScreen');
    print('marginTopForInviteYourFriendsListTile: $marginTopForInviteYourFriendsListTile');

    return Scaffold(
        appBar: null,
        backgroundColor: const Color(0xFFF9F9F9),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: paddingLeftAndRight),
          child: Column(
              children: [

                ///* futureImplement: dynamic update of user profile picture
                /// User Profile Picture
                Container(
                  // color: Colors.black,
                    width: double.infinity,
                    margin: EdgeInsets.only(
                        top: marginTopForUserProfilePicture
                    ),
                    alignment: Alignment.center,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Image.asset(
                      'assets/images/account_one_account_five/profile_picture.png'
                    )
                ),

                ///* futureImplement: update user name automatically
                /// User Name Container
                Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(
                        top: marginTopForUserNameContainer
                    ),
                    alignment: Alignment.center,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Text(
                      'Jonathan Doeman',
                      style: TextStyle(
                        fontWeight: FontWeight.w500
                      ),
                    )
                ),

                ///* futureImplement: obtain verification status automatically
                /// Verification Status (Contained)
                Container(
                    height: heightOfVerificationStatusContainer,
                    width: widthOfVerificationStatusContainer,
                    margin: EdgeInsets.only(
                        top: marginTopForVerificationStatusContainer
                    ),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Color(0xFFE4F6F9),
                      borderRadius: BorderRadius.circular(36)
                    ),
                    child: FittedBox(
                      child: Text(
                        'Verified',
                        style: TextStyle(
                          fontSize: 12
                        ),
                      ),
                    ),
                ),


                /// Column of List Tiles
                Column(
                  children: [

                    /// 'Invite Your Friends' ListTile
                    ///
                    CustomListTile(
                      heightOfListTile: heightOfListTile,
                      marginTop: marginTopForInviteYourFriendsListTile,
                      title: Text(
                          'Invite Your Friends',
                          style: TextStyle(
                              fontSize: 14
                          )
                      ),
                      trailing: IconButton(
                        onPressed: () => {},
                        icon: Icon(Icons.keyboard_arrow_right),
                      ),
                    ),

                    /// 'Personal Details' ListTile

                    CustomListTile(
                      heightOfListTile: heightOfListTile,
                      marginTop: marginTopForConnectedCardsListTile,
                      title: Text(
                          'Personal Details',
                          style: TextStyle(
                              fontSize: 14
                          )
                      ),
                      trailing: IconButton(
                        onPressed: () => {},
                        icon: Icon(Icons.keyboard_arrow_right),
                      ),
                    ),

                    /// 'Connected Cards' ListTile
                    CustomListTile(
                      heightOfListTile: heightOfListTile,
                      marginTop: marginTopForSettingsListTile,
                      title: Text(
                          'Connected Cards',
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

                /// 'Settings' List Tile
                CustomListTile(
                  heightOfListTile: heightOfListTile,
                  marginTop: marginTopForSettingsListTile,
                  title: Text(
                      'Settings',
                      style: TextStyle(
                          fontSize: 14
                      )
                  ),
                  trailing: IconButton(
                    onPressed: () => {},
                    icon: Icon(Icons.keyboard_arrow_right),
                  ),
                ),

                /// 'Cancel' Button
                Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: marginTopForButtomNavBar),
                    child: Text(
                      'Logout',
                      style: TextStyle(
                          color: Color(0xFFF23C3C),
                          fontSize: 14,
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
































