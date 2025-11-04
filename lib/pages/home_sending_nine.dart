import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import 'package:provider/provider.dart';
import 'package:rolling_switch/rolling_switch.dart';

import '../widgets/more/custom_list_tile.dart';
import '../providers/device_dimensions.dart';


/// Recent People
class HomeSendingNine extends StatelessWidget{

  ///* futureImplement: retrieve 'Recent People's ' info and relevant icons | logo |
  /// leading icon online | offline.. ensure that it's done before this page
  /// loads (recommendation: do this via a provider )..
  ///* pretendCode: 'recent people'..
  Map<int, Map<String, String>> contacts = {
    /// id: {
    ///   person_name: ...,
    ///   account_number: ...,
    ///   image_url_or_image_file_location: ...
    ///  }
    /// can be changed later to:
    /// id: {person.name: contact.url).. with the aid of a data model..

    0: {
      'person_name': 'Rohit Dennis',
      'account_number': 'xxxx5558',
      'image_file_location': '',
    },

    1: {
      'person_name': 'Nafeesa Rogers',
      'account_number': 'xxxx5585',
      'image_file_location': '',
    },

    2: {
      'person_name': 'Morwenna Wormald',
      'account_number': 'xxxx5855',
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

  /// height of fuse's contacts share list view builder
  double heightOfListViewBuilder = 0;

  /// ratio to apply for elements (in order) when calculating each element's
  /// margin top. source : design v1
  double marginTopRatioForRecentPeopleTitle = 0.120689655;
  double marginTopRatioForRecentPeopleSubMessage = 0.024630542;
  double marginTopRatioForFirstListTile = 0.040024631;

  /// ratio to apply when calculating the height of list tile
  /// source : design v1
  double ratioHeightOfListTile = 0.099753695;

  /// ratio to apply when calculating the height of 'Recent people'
  /// list view builder
  double heightOfListViewBuilderRatio = 0.80;

  /// margin to apply to each element (in order)
  double marginTopForRecentPeopleTitle = 0;
  double marginTopForRecentPeopleSubMessage = 0;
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

    marginTopForRecentPeopleTitle =
        marginTopRatioForRecentPeopleTitle * heightOfDeviceScreen;

    marginTopForRecentPeopleSubMessage =
        marginTopRatioForRecentPeopleSubMessage * heightOfDeviceScreen;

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

                /// 'Recent People' Message
                Container(
                    margin: EdgeInsets.only(
                        top: marginTopForRecentPeopleTitle,
                        left: paddingLeftAndRight,
                        right: paddingLeftAndRight),
                    alignment: Alignment.centerLeft,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Text(
                      'Recent People',
                      style: TextStyle(
                        fontFamily: 'SF-Pro',
                        fontWeight: FontWeight.w400,
                        fontSize: 24,
                      ),
                      softWrap: true,
                    )
                ),

                /// 'Recent People' SubMessage
                Container(
                  margin: EdgeInsets.only(
                    top: marginTopForRecentPeopleSubMessage,
                  ),
                  padding: EdgeInsets.only(
                    left: paddingLeftAndRight,
                    right: paddingLeftAndRight,
                    // bottom: marginTopRatioForWhoAreYouSendingToSubMessage,
                  ),
                  alignment: Alignment.centerLeft,

                  child: Text(
                    'People you sent money to within the past three weeks',
                    style: TextStyle(
                      fontFamily: 'SF-Pro',
                      fontWeight: FontWeight.w100,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),

                ),

                ///* futureImplement: ensure 'Recent People's ' info and
                /// related image are retrieved automatically (internet or local)..
                /// as described earlier above..
                /// List of 'Recent People'
                Container(
                  height: heightOfListViewBuilder,
                  child: ListView.builder(
                      padding: EdgeInsets.all(0),
                      itemCount: contacts.length ,
                      itemBuilder: (context, itemCount){
                        print('itemCount: $itemCount');

                        ///* futureImplement: Upgrade to dismissible
                        /// ListTile
                        return CustomListTile(
                          isApplyBorderRadius: false,
                          heightOfListTile: heightOfListTile,
                          marginTop: itemCount == 0 ? marginTopForFirstListTile: 0,
                          paddingLeft: paddingLeftAndRight,
                          paddingRight: paddingLeftAndRight,
                          // leading: null,
                          title: Text(
                              contacts[itemCount]!['person_name']!,
                              style: TextStyle(
                                fontSize: 14
                              ),
                          ),
                          subtitle: Text(
                              contacts[itemCount]!['account_number']!,
                              style: TextStyle(
                                  fontSize: 12
                              )
                          ),
                          trailing: IconButton(
                            onPressed: () => {},
                            icon: Icon(Icons.clear, size: 14),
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
