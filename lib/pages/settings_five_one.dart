import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../providers/device_dimensions.dart';

import 'package:provider/provider.dart';
import 'package:rolling_switch/rolling_switch.dart';

import '../widgets/more/custom_list_tile.dart';

class SettingsFiveOne extends StatelessWidget{

  ///* futureImplement: retrieve contacts info and relevant icons | logo |
  /// leading icon online | offline.. ensure that it's done before this page
  /// loads (recommendation: do this via a provider )..
  ///* pretendCode: contacts..
  Map<int, Map<String, String>> contacts = {
    /// id: {contact.name: image_url_or_image_file_location)..
    /// can be changed later to:
    /// id: {contact.name: contact.url).. with the aid of a data model..

    0: {
      'contact_name': 'Rohit Dennis',
      'phone_number': '+1 555 555 555',
      'image_file_location': '',
    },

    1: {
      'contact_name': 'Nafeesa Rogers',
      'phone_number': '+1 585 555 555',
      'image_file_location': '',
    },

    2: {
      'contact_name': 'Morwenna Wormald',
      'phone_number': '+1 555 558 555',
      'image_file_location': '',
    },

    3: {
      'contact_name': 'Emma Rowe',
      'phone_number': '+1 555 555 585',
      'image_file_location': '',
    },

    4: {
      'contact_name': 'Rhys Duffy',
      'phone_number': '+1 855 555 555',
      'image_file_location': '',
    },

    5: {
      'contact_name': 'Zoe Garner',
      'phone_number': '+1 558 555 555',
      'image_file_location': '',
    }
  };

  /// as is
  double heightOfDeviceScreen = 0;

  double widthOfDeviceScreen = 0;

  /// padding to apply to this screen | page
  double paddingLeftAndRight = 0;

  /// height to apply to list tile(s)
  double heightOfListTile = 0;

  /// height of xr contacts share list view builder
  double heightOfListViewBuilder = 0;

  /// ratio to apply for elements (in order) when calculating each element's
  /// margin top. source : design v1
  double marginTopRatioForWhoAreYouSendingToTitle = 0.120689655;
  double marginTopRatioForWhoAreYouSendingToSubMessage = 0.024630542;
  double marginTopRatioForFirstListTile = 0.040024631;

  /// ratio to apply when calculating the height of switch list tile
  /// source : design v1
  double ratioHeightOfListTile = 0.099753695;

  /// ratio to apply when calculating the height of fuse contacts share
  /// list view builder
  double heightOfListViewBuilderRatio = 0.80;

  /// margin to apply to each element (in order)
  double marginTopForWhoAreYouSendingToTitle = 0;
  double marginTopForWhoAreYouSendingToSubMessage = 0;
  double marginTopForFirstListTile = 0;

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

    marginTopForFirstListTile
    = marginTopRatioForFirstListTile * heightOfDeviceScreen;

    /// extra(s): retrieve padding left and right
    paddingLeftAndRight =
        deviceDimensionsProvider.getPaddingLeftAndRightForAllPages();

    /// HEIGHTS

    /// height to apply to list tiles
    heightOfListTile = ratioHeightOfListTile * heightOfDeviceScreen;

    /// Height Of List View Builder ..
    heightOfListViewBuilder =
        heightOfListViewBuilderRatio * heightOfDeviceScreen;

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

    print('marginTopRatioForFirstListTile: $marginTopRatioForFirstListTile');
    print('heightOfDeviceScreen: $heightOfDeviceScreen');


    return Scaffold(
        appBar: null,
        backgroundColor: Color(0xFFFFFFFF),
        body: Container(
          child: Column(
              children: [

                /// 'Invite a friend' Message
                Container(
                    margin: EdgeInsets.only(
                        top: marginTopForWhoAreYouSendingToTitle,
                        left: paddingLeftAndRight,
                        right: paddingLeftAndRight),
                    alignment: Alignment.centerLeft,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Text(
                      'Invite a friend',
                      style: TextStyle(
                        fontFamily: 'SF-Pro',
                        fontWeight: FontWeight.w400,
                        fontSize: 18,
                      ),
                      softWrap: true,
                    )
                ),

                /// 'Invite a friend' SubMessage
                Container(
                  margin: EdgeInsets.only(
                    top: marginTopForWhoAreYouSendingToSubMessage,
                  ),
                  padding: EdgeInsets.only(
                    left: paddingLeftAndRight,
                    right: paddingLeftAndRight,
                    // bottom: marginTopRatioForWhoAreYouSendingToSubMessage,
                  ),
                  alignment: Alignment.centerLeft,

                  child: Text(
                    'Invite your friends and earn rewards',
                    style: TextStyle(
                      fontFamily: 'SF-Pro',
                      fontWeight: FontWeight.w100,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),

                ),

                ///* futureImplement: ensure contacts' info and
                /// related image are retrieved automatically (internet or local)..
                /// as described earlier above..
                /// List of All Contacts
                Container(
                  height: heightOfListViewBuilder,
                  child: ListView.builder(
                      padding: EdgeInsets.all(0),
                      /// increased by one to account for the 'Share Link' Tile
                      itemCount: contacts.length + 1,
                      itemBuilder: (context, itemCount){
                        print('itemCount: $itemCount');

                        /// ListTile
                        return CustomListTile(
                          color: itemCount == 0 ? Color(0xFF6EA0FF).withOpacity(0.06) : Colors.white,
                          isApplyBorderRadius: false,
                          heightOfListTile: heightOfListTile,
                          marginTop: itemCount == 0 ? marginTopForFirstListTile: 0,
                          paddingLeft: paddingLeftAndRight,
                          paddingRight: paddingLeftAndRight,
                          // leading: null,
                          title: itemCount == 0 ?
                          Text(
                              'Share Link',
                            style: TextStyle(
                                fontSize: 14
                            )
                          ) :

                          Text(
                              contacts[itemCount - 1]!['contact_name']!,
                              style: TextStyle(
                                  fontSize: 14
                              )
                          ),

                          subtitle: itemCount == 0 ? null : Text(
                              contacts[itemCount - 1 ]!['phone_number']!,
                              style: TextStyle(
                                fontSize: 12
                              )
                          ),
                          trailing: IconButton(
                            onPressed: () => {},
                            icon: Icon(Icons.keyboard_arrow_right),
                          ),
                        );
                      }
                  ),
                ),

              ]
          ),
        )
    );

  }
}
