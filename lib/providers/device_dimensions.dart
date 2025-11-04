import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

/// This is the class responsible for holding the data about a user's device
/// screen
class DeviceDimensions with ChangeNotifier{
  /// hold string which represents _dimensions and _checkers data stored in a
  /// user's local device ..
  Future<bool>? _savedCheckersString;
  Future<bool>? _savedDimensionsString;
  /// hold _dimensions
  ///* moveCurrent: move _dimensions to (Shared Preferences) -> phone storage..
  /// holds all necessary dimensions and measurements relating to the user's
  /// device screen... for now
  Map _dimensions = {
    'heightOfTheDeviceScreen' : 0.toDouble(),
    'widthOfTheDeviceScreen' : 0.toDouble(),
    'heightOfTheDeviceStatusBar' : 0.toDouble(),
    'heightOfTheDeviceBottomOffset': 0.toDouble(),
    'paddingLeftAndRightRatioForAllPages' : 0.toDouble()
  };
  ///* moveCurrent: move _checkers to (Shared Preferences) -> phone storage..
  /// booleans to check different things relating to the user's device..
  Map _checkers = {
    /// checker variable (boolean) -> for whether or not the dimensions for a user's
    /// device have been calculated and saved.
    'hasGottenAndSavedAppDimensions': false,
    ///* toBeDefined
    /// check whether the user's device is a smartphone
    'isSmartPhone' : false,
    ///* toBeDefined
    /// check whether the user's device is a midsize tablet
    'isMiniTablet' : false,
    ///* toBeDefined
    /// check whether the user's device is a large-size tablet
    'isLargeTablet' : false,
  };
  /// a getter -> to check whether or not the dimensions for a user's
  /// device have been calculated and saved. If it's not already been done,
  /// return false to the 'requester'.. then go get it and save it
  get hasGottenAndSavedAppDimensionsChecker{
    return _checkers['hasGottenAndSavedAppDimensions'];
  }
  /// a function to set the value of 'hasGottenAndSavedAppDimensions' to true
  /// once the dimensions for the user's device have been calculated and saved
  void setHasGottenAndSavedAppDimensionsCheckerToTrue(){
    _checkers['hasGottenAndSavedAppDimensions'] = true;
  }
  /// used to store the calculated value for the height of the device's screen
  void saveHeightOfTheDeviceScreen(double value){
    _dimensions['heightOfTheDeviceScreen'] = value;
  }
  /// used to retrieve the height of the device's screen
  double getHeightOfTheDeviceScreen(){
    return _dimensions['heightOfTheDeviceScreen'];
  }
  /// used to store the calculated value for the width of the device's screen
  void saveWidthOfTheDeviceScreen(double value){
    _dimensions['widthOfTheDeviceScreen'] = value;
  }
  /// used to retrieve the width of the device's screen
  double getWidthOfTheDeviceScreen(){
    return _dimensions['widthOfTheDeviceScreen'];
  }
  /// used to store the calculated value for the height of the device's status
  /// bar
  void saveHeightOfTheDeviceStatusBar(double value){
    _dimensions['heightOfTheDeviceStatusBar'] = value;
  }
  /// used to retrieve the height of the device's status bar
  double getHeightOfTheDeviceStatusBar(){
    return _dimensions['heightOfTheDeviceStatusBar'];
  }
  /// used to store the calculated value for the height of the device's bottom
  /// offset
  void saveHeightOfTheDeviceBottomOffset(double value){
    _dimensions['heightOfTheDeviceBottomOffset'] = value;
  }
  /// used to retrieve the height of the device's bottom offset
  double getHeightOfTheDeviceBottomOffset(){
    return _dimensions['heightOfTheDeviceBottomOffset'];
  }
  /// used to store the calculated value for the left and right padding of every
  /// page
  void savePaddingLeftAndRightForAllPages(double value){
    _dimensions['paddingLeftAndRightRatioForAllPages'] = value;
  }
  /// used to retrieve the left and right padding that should be applied to
  /// every page
  double getPaddingLeftAndRightForAllPages(){
    return _dimensions['paddingLeftAndRightRatioForAllPages'];
  }
  /// a method to decide and save information about what device type a user is
  /// using..
  void setDeviceType(shortestWidth){
    /// casual deduction -> that if the shortest width of the user's device is
    /// lesser than 600, the device is a smartphone
    if(shortestWidth < 600){
      _checkers['isSmartPhone'] = true;
    }
    /// that if the shortest width of the tablet is greater than 600 but lesser
    /// than 1536, the user's device is a mini tablet
    /// -> supporting source; https://tinyurl.com/usvyen9r
    else if(shortestWidth < 1536){
      _checkers['isMiniTablet'] = true;
    }
    /// casual deduction -> that if the shortest width of the user's device is
    /// greater than 1536, the device is a large tablet
    else if(shortestWidth > 1536){
      _checkers['isLargeTablet'] = true;
    }
  }
  /// retrieve device type
  String getDeviceType(){
    String _smartPhoneType = '';
    List _smartPhoneTypeList = _checkers.keys.toList().getRange(1, 4).toList(); // to ensure data is from source map

    for(var i in _smartPhoneTypeList){
      if(_checkers[i]){
        _smartPhoneType = i;
        break;
      }
    }
    return _smartPhoneType;
  }
  /// method to store Data locally to user's device
  void storeDataLocallyToDevice() async{
    /// convert _dimensions and _checkers to string : for use by shared
    /// preferences
    String _checkersString = json.encode(_checkers);
    String _dimensionsString = json.encode(_dimensions);
    SharedPreferences preferences = await SharedPreferences.getInstance();
    _savedCheckersString
    = preferences.setString('checkersString', _checkersString);
    _savedDimensionsString
    = preferences.setString('dimensionsString', _dimensionsString);
  }
  /// method to convert _checkersString and _dimensionsString to a map
  Future<bool> retrieveDimensionsAndCheckersData() async{
    /// true if _dimensions and _checker have not been stored on device and vice
    /// versa
    bool hasPreviouslyStoredDimensionsAndCheckersDataInLocalStorage;
    SharedPreferences preferences = await SharedPreferences.getInstance();
    /// retrieve _dimensionsString and _checkersString 'stringified' data
    String _dimensionsString = preferences.getString('dimensionsString').toString();
    String _checkersString = preferences.getString('checkersString').toString();
    /// convert retrieved string above to map if not null
    var _retrievedDimensionsMap
    = json.decode(_dimensionsString) == null ? null : json.decode(_dimensionsString);
    var _retrievedCheckersMap
    = json.decode(_checkersString) == null ? null : json.decode(_checkersString);
    /// necessary error handling
    try{
      /// if maps above aren't empty i.e if _dimension and _checkers data have
      /// previously been saved on the user's device local storage,
      /// set _dimensions and _checkers accordingly, otherwise set nothing ..
      /// Regardless of the circumstance, inform me whether or not the
      /// aforementioned have been saved with true and | or false..
      if(_retrievedDimensionsMap != null && _retrievedCheckersMap != null){
        print('_retrievedDimensionsMap: $_retrievedDimensionsMap');
        _dimensions = _retrievedDimensionsMap;
        _checkers = _retrievedCheckersMap;
        hasPreviouslyStoredDimensionsAndCheckersDataInLocalStorage = true;
      } else{
        hasPreviouslyStoredDimensionsAndCheckersDataInLocalStorage = false ;
      }
      return hasPreviouslyStoredDimensionsAndCheckersDataInLocalStorage;
    }
    catch (error){
      throw (
          Exception(''
          'There was an error while running retrieveDimensionsAndCheckersData '
          'method in device_dimensions provider')
      );
    }
  }
}