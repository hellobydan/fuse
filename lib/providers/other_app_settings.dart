import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../model/other_app_settings_pages.dart';
import '../model/languages_options.dart';
import '../model/security_options.dart';
import '../model/notification_options.dart';
import '../model/settings_page_options.dart';


///* futureImplement: make settings preload from local storage on every start up
class AppSettings{


  /// App Settings
  /// holds settings of language, Security, Notifications, and Settings page
  ///* futureImplement: automatically a set language to true for new user based


  Map<String, bool> _languageSettings = {
      LanguagesOptions.englishUK: true,
      ///* futureImplement: determine initial 'true' language with user's
      /// country..
      LanguagesOptions.englishUS: false,
      LanguagesOptions.french: false,
      LanguagesOptions.espanyol: false
    };

  Map<String, bool> _securitySettings = {
      SecurityOptions.enable2FA: false,
      SecurityOptions.allowFaceID: false,
      SecurityOptions.promptFingerprintLock: false
    };

  Map<String, bool> _notificationsSettings = {
      NotificationOptions.pushNotifications: false,
      NotificationOptions.smsNotifications: false,
      NotificationOptions.emailNotifications: false
  };

  Map<String, bool> _settingsPageSettings = {
      SettingsPageOptions.darkMode: false
  };

  /// list of acceptable page names or title when configuring app settings
  List _acceptableStrings =
  [

    OtherAppSettingsPages.languagesPage,
    OtherAppSettingsPages.securityPage,
    OtherAppSettingsPages.notificationsPage,
    OtherAppSettingsPages.settingsPage

  ];

  ///* futureImplement: method to set user save user country & default
  /// language to database and user device (local device)
  ///* PretendCode
  setUserCountryAndDefaultLanguage({String countryName = ''}){

    /// first time setting user country
    /// Country should be set based on IP address
    ///* secureAPI


  }


  ///* futureImplement: method to retrieve user country from user device
  /// (local device) or database (where local device data 'not present' | error)
  ///* PretendCode
  get userCountryAndDefaultLanguage{

  }

  /// method to determine settings to configure and class that's relevant the
  /// specified page..
  Map determineSettingsToUpdate({required String pageTitle}){


    /// determining settings to configure
    Map _settingsToConfigure = {};
    /// boolean that specifies whether or not the boolean value of other
    /// switchable settings within the same origin page as the above
    /// _settingsToConfigure should be set to an opposite (boolean) value
    bool? switchOtherSamePageValues;

    if (pageTitle == _acceptableStrings[0]){
      _settingsToConfigure = _languageSettings;
      switchOtherSamePageValues = true;
    }
    else if (pageTitle == _acceptableStrings[1]){
      _settingsToConfigure = _securitySettings;
      switchOtherSamePageValues = false;
    }
    else if (pageTitle == _acceptableStrings[2]){
      _settingsToConfigure = _notificationsSettings;
      switchOtherSamePageValues = false;
    }
    else if (pageTitle == _acceptableStrings[3]){
      _settingsToConfigure = _settingsPageSettings;
      switchOtherSamePageValues = false;
    }
    else{
      if (_acceptableStrings.contains(pageTitle) == false){
        throw (Exception(
            'Other Apps Settings Provider:\n'
                'Error determining settings to configure. '
                'Specified Page Title string is not acceptable'
        ));
      }
    }

    return {
      '_settingsToConfigureMap': _settingsToConfigure,
      '_isSwitchOtherSamePageValues': switchOtherSamePageValues!
    };
  }


  /// configure app settings
  updateAppSettings(
      {
        /// page name or title
        required String pageTitle,
        /// tile string or name i.e the selection or option that has been
        /// enabled or disabled
        required String tileString,
        /// Tile's 'switch or 'check' symbol boolean value
        /// option has been set to false and not 'required' to allow for
        /// operation flexibility..
        required bool tileValue
        }) async{

    print('got into updateAppSettings');
    print('tileValue: $tileValue');
    print('tileString: $tileString');


    /// map or settings to be configured && its corresponding class
    Map _settingsToUpdate = determineSettingsToUpdate(
        pageTitle: pageTitle
    );

    Map _settingsToUpdateMap = _settingsToUpdate['_settingsToConfigureMap'];
    var _isSwitchOtherSamePageValues = _settingsToUpdate['_isSwitchOtherSamePageValues'];

    print('_settingsToUpdateMap before update: $_settingsToUpdateMap');


    /// updating values for settings to be configured..
    try{
      _settingsToUpdateMap.forEach((key, value) {

        /// set every option that's not equal to the specified tile string or
        /// option to the opposite boolean value of 'tileValue'
        if (_isSwitchOtherSamePageValues == true && key != tileString) {
          _settingsToUpdateMap[key] = !tileValue;
        }

        /// set the specified tileString to tileValue
        if (key == tileString) {
          _settingsToUpdateMap[key] = tileValue;
        }
      });
    }
    catch (error){
      throw (Exception('Error updating $pageTitle setting\n. '
          'The tile String you specified is invalid.')
      );
    }

    print('_settingsToUpdateMap after update: $_settingsToUpdateMap');

    ///* futureImplement: save update to 'api | database'
    /// convert updated settings (map) to string : for use by shared
    /// preferences
    String _configuredSettingsString = json.encode(_settingsToUpdateMap);

    SharedPreferences preferences = await SharedPreferences.getInstance();

    /// saving configured settings to user device (local storage)
    String savedSettingsTitleForSharedPreference =
        pageTitle[0].toLowerCase() + pageTitle.substring(1) + 'Settings';

    Future<bool> _hasSavedConfiguredSettingsStringToLocalStorage
    = preferences.setString('${savedSettingsTitleForSharedPreference} ', _configuredSettingsString);

    _hasSavedConfiguredSettingsStringToLocalStorage.then((hasSaved){
      print('has saved ${savedSettingsTitleForSharedPreference} to local storage: $hasSaved');
    });


    /// TRIGGER SPECIFIED PAGE UPDATE
    // print('_settingsToConfigureClass: ${_settingsToConfigureClass.runtimeType}');
    // _settingsToConfigureClass.triggerPageRefresh();
    // notifyListeners();
  }

  // /// retrieve all options' setting from notification settings
  // List<bool> retrieveAllNotificationsSettingsOptionsSwitchValue(){
//
  //   List<bool> listToReturn = [];
//
  //   _notificationsSettings.forEach((key, value) {
  //     listToReturn.add(value);
  //   });
//
  //   print('completed operation: ${listToReturn}');
  //   return listToReturn;
  // }
//
  // /// retrieve a specific option's setting from notification settings
  // bool retrieveSpecificNotificationsSettingsOptionsSwitchValue({
  //   /// an option within Notification Settings
  //   required tileString
  // }){
  //   try{
  //     return _notificationsSettings[tileString]!;
  //   }
  //   catch(error){
  //     throw (Exception('Error retrieving notification setting(s):\n'
  //         'The tileString ($tileString) you specified invalid'));
  //   }
  // }

  ///* futureImplement: method to update the sentences or words in each app page
  /// based on user's language

}





/// LANGUAGE SETTINGS..
/// Notifier to update Language Settings page
class LanguageSettings extends AppSettings with ChangeNotifier{

  /// updateLanguageSettings
  @override
  updateAppSettings({

    /// page name or title
    pageTitle = OtherAppSettingsPages.languagesPage, //'Language',
    /// tile string or name i.e the selection or option that has been
    /// enabled or disabled
    required String tileString,
    /// Tile's 'switch or 'check' symbol boolean value
    /// option has been set to false and not 'required' to allow for
    /// operation flexibility..
    required bool tileValue
  }){

    super.updateAppSettings(
        pageTitle: pageTitle,
        tileString: tileString,
        tileValue: tileValue
    );



    // notifyListeners();
  }

  /// manually notify listeners..
  void manuallyNotifyListeners(){

    notifyListeners();

  }

  /// retrieve all options' setting from Language settings
  Map<String, bool> retrieveAllOptionsSwitchValue(){

    Map<String, bool> mapToReturn = _languageSettings;
    // _languageSettings.forEach((key, value) {
    //   listToReturn.add(value);
    // });

    return mapToReturn;
  }

  /// retrieve a specific option's setting from Language settings
  bool retrieveSpecificOptionsSwitchValue({
    /// an option within Language Settings
    required String tileString
  }){
    try{

      return _languageSettings[tileString]!;
    }
    catch(error){
      throw (Exception('Error retrieving security setting(s):\n'
          'The tileString ($tileString) you specified is invalid'));
    }
  }

  /// retrieve current language
  String retrieveCurrentLanguage(){

    try{

      String _currentLanguage = '';

      _languageSettings.forEach((key, value) {
        /// based on 'hard code' that only a language option can be set to
        /// 'true'
        if (value == true){
          _currentLanguage = key;
        }

      });

      return _currentLanguage;

    }
    catch(error){
      throw (Exception('Error retrieving current language:\n'
          'You should check the code'));
    }
  }

}




/// SECURITY SETTINGS
/// Notifier to update Security Settings Page
class SecuritySettings extends AppSettings with ChangeNotifier{

  /// updateSecuritySettings
  @override
  updateAppSettings({

    /// page name or title
    pageTitle = OtherAppSettingsPages.securityPage,
    /// tile string or name i.e the selection or option that has been
    /// enabled or disabled
    required String tileString,
    /// Tile's 'switch or 'check' symbol boolean value
    /// option has been set to false and not 'required' to allow for
    /// operation flexibility..
    required bool tileValue
  }){

    super.updateAppSettings(
        pageTitle: pageTitle,
        tileString: tileString,
        tileValue: tileValue
    );

    notifyListeners();
  }

  /// retrieve all options' setting from security settings
  Map<String, bool> retrieveAllOptionsSwitchValue(){

    Map<String, bool> mapToReturn = _securitySettings;
    // _securitySettings.forEach((key, value) {
    //   listToReturn.add(value);
    // });

    return mapToReturn;
  }

  /// retrieve a specific option's setting from security settings
  bool retrieveSpecificOptionsSwitchValue({
    /// an option within Security Settings
    required String tileString
  }){
    try{

      return _securitySettings[tileString]!;

    }
    catch(error){
      throw (Exception('Error retrieving security setting(s):\n'
          'The tileString ($tileString) you specified is invalid'));
    }
  }

}






/// NOTIFICATION SETTINGS
/// Notifier to update Notification Settings page
class NotificationsSettings extends AppSettings with ChangeNotifier{

  /// updateNotificationsSettings
  @override
  updateAppSettings({

    /// page name or title
    pageTitle = OtherAppSettingsPages.notificationsPage,
    /// tile string or name i.e the selection or option that has been
    /// enabled or disabled
    required String tileString,
    /// Tile's 'switch or 'check' symbol boolean value
    /// option has been set to false and not 'required' to allow for
    /// operation flexibility..
    required bool tileValue
  }){

    super.updateAppSettings(
        pageTitle: pageTitle,
        tileString: tileString,
        tileValue: tileValue
    );

    notifyListeners();
  }

  /// retrieve all options' setting from notification settings
  Map<String, bool> retrieveAllOptionsSwitchValue(){

    Map<String, bool> mapToReturn = _notificationsSettings;

    // _notificationsSettings.forEach((key, value) {
    //   listToReturn.add(value);
    // });

    print('completed operation: ${mapToReturn}');
    return mapToReturn;
  }

  /// retrieve a specific option's setting from notification settings
  bool retrieveSpecificOptionsSwitchValue({
    /// an option within Notification Settings
    required String tileString
  }){

    print('trying');

    try{
      return _notificationsSettings[tileString]!;
    }
    catch(error){
      throw (Exception('Error retrieving notification setting(s):\n'
          'The tileString ($tileString) you specified is invalid'));
    }
  }

  void triggerPageRefresh(){
    print('got into trigger page refresh');
    notifyListeners();
  }

}



class SettingsPageSettings extends AppSettings with ChangeNotifier{

  /// updateSettingsPageSettings
  @override
  updateAppSettings({

    /// page name or title..
    pageTitle = OtherAppSettingsPages.settingsPage,
    /// tile string or name i.e the selection or option that has been
    /// enabled or disabled
    required String tileString,
    /// Tile's 'switch or 'check' symbol boolean value
    /// option has been set to false and not 'required' to allow for
    /// operation flexibility..
    required bool tileValue
  }){

    super.updateAppSettings(
        pageTitle: pageTitle,
        tileString: tileString,
        tileValue: tileValue
    );

    notifyListeners();
  }

  /// retrieve all options' setting from settingsPage settings
  Map<String, bool> retrieveAllOptionsSwitchValue(){

    Map<String, bool> mapToReturn = _settingsPageSettings;

    // _notificationsSettings.forEach((key, value) {
    //   listToReturn.add(value);
    // });

    print('completed operation: ${mapToReturn}');
    return mapToReturn;

  }

  /// retrieve a specific option's setting from settingsPage settings..
  /// Use 'retrieve Dark Mode' method .. dark mode boolean is the only option
  /// available..
  bool retrieveSpecificOptionsSwitchValue({
    /// an option within settingsPage Settings
    required String tileString
  }){

    try{
      return _settingsPageSettings[tileString]!;
    }
    catch(error){
      throw (Exception('Error retrieving notification setting(s):\n'
          'The tileString ($tileString) you specified is invalid'));
    }
  }

  /// retrieve dark mode
  bool retrieveDarkModeSetting(){

    try{

      bool? _currentDarkModeSetting;

      _currentDarkModeSetting =
      _settingsPageSettings[SettingsPageOptions.darkMode];

      return _currentDarkModeSetting!;

    }
    catch(error){
      throw (Exception('Error retrieving current dark mode setting:\n'
          'You should check the code'));
    }
  }

  void triggerPageRefresh(){
    print('got into trigger page refresh');
    notifyListeners();
  }

}