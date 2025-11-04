import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '/providers/other_app_settings.dart';

import '/model/other_app_settings_pages.dart';

/// CustomSwitchListTile Widget
class CustomSwitchListTileOrCheckSwitchListTile extends StatelessWidget{

  CustomSwitchListTileOrCheckSwitchListTile({
    required this.isConfigureSwitchValueFromOriginPage,
    required this.heightSwitchListTile,
    required this.screenOrPageName,
    required this.tileTitle,
    required this.contentPaddingLeft,
    required this.contentPaddingRight,
    this.ixrCheckSymbolInsteadOfSwitch = false,
    this.marginTopForSwitchListTile = 0,
    this.borderSideTopColor =  Colors.transparent,
    this.switchsValueFromOrigin
  });

  final bool isConfigureSwitchValueFromOriginPage;
  final double marginTopForSwitchListTile;
  final double heightSwitchListTile;
  final String screenOrPageName;
  final String tileTitle;
  final double contentPaddingLeft;
  final double contentPaddingRight;
  final bool ixrCheckSymbolInsteadOfSwitch;
  final Color borderSideTopColor;
  final bool? switchsValueFromOrigin;


  /// get text style the list tile's title if:
  /// a. check symbol is true..
  /// b. isConfigureSwitchValueFromOriginPage is true and
  /// c. switchsValueFromOrigin = true i.e the option's value has been set to
  ///    true
  TextStyle getTextStyle(){

    TextStyle textStyle;

    if (
        ixrCheckSymbolInsteadOfSwitch == true &&
        isConfigureSwitchValueFromOriginPage == true &&
        switchsValueFromOrigin == true
    ){

      textStyle = TextStyle(

          color: Color(0xFF7251FE)

      );
    }
    else
      return textStyle = TextStyle();

    return textStyle;
  }



  @override
  Widget build(BuildContext context){

    return Container(

      margin: EdgeInsets.only(
          top:marginTopForSwitchListTile
      ),
      height: heightSwitchListTile,
      alignment: Alignment.center,
      decoration: BoxDecoration(
          border: Border(
              top: BorderSide(
                  color: borderSideTopColor
              ),
              bottom: BorderSide(
                  color: Color(0xFFECECEC)
              ),
          )
      ),
      child: ListTile(
        contentPadding: EdgeInsets.only(
            left: contentPaddingLeft,
            right: contentPaddingRight
        ),
        title: Text(
          tileTitle,
          style: getTextStyle(),
        ),
        ///*futureImplement: what happens after switch is
        /// toggled..
        trailing: PurpleSwitchOrCheckMark(
          isConfigureSwitchValueFromOriginPage: isConfigureSwitchValueFromOriginPage,
          switchsValueFromOrigin: switchsValueFromOrigin,
          screenNameOrPageTitle: screenOrPageName,
          ixrCheckMarkInsteadOfSwitch: ixrCheckSymbolInsteadOfSwitch,
          pageOption: tileTitle,
        ),
      ),
    );
  }
}


/// Purple switch or Check Mark
class PurpleSwitchOrCheckMark extends StatefulWidget{

  PurpleSwitchOrCheckMark({
    /// value to configure realtime setting of each tile or option

    /// title of the origin page.
    /// Origin page refers to the the page that holds the parent tile that
    /// contains this Purple Switch widget.
    required this.screenNameOrPageTitle,
    /// 'title' of the parent tile
    required this.pageOption,
    /// specify if the switch's value should be configured within
    /// 'PurpleSwitch' widget to avoid 'expensive' re-build of the origin page
    /// or if it should be configured within the origin page.
    /// Note that it is necessary to specify the switch value in the origin
    /// page if this attribute is set to true..
    required this.isConfigureSwitchValueFromOriginPage,
    /// the switch's value
    this.switchsValueFromOrigin,
    this.ixrCheckMarkInsteadOfSwitch = false
  });

  final String screenNameOrPageTitle;
  final String pageOption;
  final bool isConfigureSwitchValueFromOriginPage;
  bool? switchsValueFromOrigin;
  bool ixrCheckMarkInsteadOfSwitch;


  @override
  State<PurpleSwitchOrCheckMark> createState() => _PurpleSwitchOrCheckMarkState();
}


/// Purple Switch State
class _PurpleSwitchOrCheckMarkState extends State<PurpleSwitchOrCheckMark> {

  /// switch's Value
  bool? _switchsValue;

  /// change notifier required to set
  /// (widget.isConfigureSwitchValueFromOriginPage == false) or get
  /// switch's value
  var changeNotifierToRetrieveOrUpdateSwitchValue;

  /// listen or not to listen - change notifier
  bool isListen = false;

  /// boolean that specifies whether or not changeNotifierToGetSwitchValueFrom
  /// has been determined or obtained..
  bool hasDeterminedChangeNotifierToToRetrieveOrUpdateSwitchValue = false;

  /// double to keep track of the number of Language settings page that have
  /// been set already..
  double countNumberOfOptionsSetLanguagePage = 0;

  // /// listen to change notifier boolean(s)
  // bool isListenToNotifierSettingsPageSettings = false;

  // /// Change notifiers required to set a switch's value..
  // var changeNotifierRequiredToUpdateSwitchsValue;

  // /// boolean that specifies whether or not
  // /// changeNotifierRequiredToUpdateSwitchsValue has been determined or obtained
  // bool hasDeterminedChangeNotifierRequiredToUpdateSwitchsValue = false;


  /// method to configure change notifier required to set a switch's value..
  void getChangeNotifierRequiredToUpdateSwitchsValue({
    required BuildContext context
  }){

  }



  /// method to set switch's value (_switchsValue) to switchValueFromOrigin if
  /// switch value should be configured from origin page..
  /// i.e if isConfigureSwitchValueFromOriginPage is true..
  void _setSwitchsValueAsSwitchValueFromOrigin(){

    /// if switch value is not to be calculated from within this Purple Switch
    /// widget, ensure that the switch's value (switchsValueFromOrigin) has been
    /// specified from origin page i.e it's not null, then set purple switch's
    /// boolean value to equal switchsValueFromOrigin
    if (widget.switchsValueFromOrigin == null){

      throw (Exception('Error: Purple Switch Widget:\n'
          'You have not specified a switch value for Purple Switch from\n '
          'origin page while isConfigureSwitchValueFromOriginPage has been set '
          'to true'));
    }
    else if (widget.switchsValueFromOrigin != null){
      _switchsValue = widget.switchsValueFromOrigin;
    }
  }

  /// Configure the change notifier required to set ( when
  /// widget.isConfigureSwitchValueFromOriginPage == false..) or retrieve a
  /// switch's value
  didChangeDependencies(){

    super.didChangeDependencies();

    print('got into didChangeDependencies: custom_switch_list_tile');

    /// configuring change notifier required to set or retrieve a switch's
    /// value..
    if (hasDeterminedChangeNotifierToToRetrieveOrUpdateSwitchValue == false){

      List _acceptableStrings = const
      [
        OtherAppSettingsPages.languagesPage,
        OtherAppSettingsPages.securityPage,
        OtherAppSettingsPages.notificationsPage,
        OtherAppSettingsPages.settingsPage
      ];

      if (widget.screenNameOrPageTitle == _acceptableStrings[0]){
        changeNotifierToRetrieveOrUpdateSwitchValue =
            Provider.of<LanguageSettings>(context, listen: isListen);
      }
      else if (widget.screenNameOrPageTitle == _acceptableStrings[1]){
        changeNotifierToRetrieveOrUpdateSwitchValue =
            Provider.of<SecuritySettings>(context, listen: isListen);
      }
      else if (widget.screenNameOrPageTitle == _acceptableStrings[2]){
        changeNotifierToRetrieveOrUpdateSwitchValue =
            Provider.of<NotificationsSettings>(context, listen: isListen);
      }
      else if (widget.screenNameOrPageTitle == _acceptableStrings[3]){
        changeNotifierToRetrieveOrUpdateSwitchValue =
            Provider.of<SettingsPageSettings>(context, listen: isListen);
      }
      else{
        if (_acceptableStrings.contains(widget.screenNameOrPageTitle) == false){
          throw (Exception(
              'Other Apps Settings Provider:\n'
                  'Error determining settings to configure. '
                  'Specified Page Title string is not acceptable'
          ));
        }
      }

      hasDeterminedChangeNotifierToToRetrieveOrUpdateSwitchValue = true;
    }

    // /// determining the change notifier or setting(s)
    // /// (within other_app_settings dart file) to retrieve switch
    // /// value from if widget.isConfigureSwitchValueFromOriginPage == false..
//
    // if (widget.isConfigureSwitchValueFromOriginPage == false &&
    //     hasDeterminedChangeNotifierToGetSwitchValueFrom == false){
//
    //   ///* futureImplement: where more pages specify that the switch value be
    //   /// calculated from within this widget, they'd be included in the if
    //   /// statement below..
//
    //   /// Only this option has been included as it's the only page that requires
    //   /// this method at the moment.. as per design v1..
    //   /// This means widget.isConfigureSwitchValueFromOriginPage for a switch
    //   /// that originates from a page that's not titled 'Settings' require
    //   /// widget.isConfigureSwitchValueFromOriginPage to be set to true..
    //   /// as per design v1..
    //   if (widget.screenNameOrPageTitle == 'SettingsPage'){
    //     changeNotifierToGetSwitchValueFrom =
    //         Provider.of<AppSettings>(
    //             context,
    //             /// necessary to set it to true to ensure changes
    //             /// to SettingsPage settings (e.g dark mode setting) are
    //             /// reflected in realtime.. more so, SettingsPage settings
    //             /// require that its switches' boolean value should be set
    //             /// within this widget (to avoid having to re-build the origin
    //             /// page ..
    //             listen: true
    //         );
    //     // isListenToNotifierSettingsPageSettings = true;
    //     hasDeterminedChangeNotifierToGetSwitchValueFrom = true;
    //   }
    // }
  }

  /// determine whether or not to use a switch or check mark..
  Widget _getSwitchOrCheckMark(){

    Widget? widgetToReturn;

    /// error handled..
    try{

      /// if switch value is to be configured within this widget and purple
      /// switch should be used..
      if (
        widget.isConfigureSwitchValueFromOriginPage == false &&
        widget.ixrCheckMarkInsteadOfSwitch == false
      ){


        widgetToReturn = Transform.scale(
          ///* futureImplement: dynamic sizing for
          /// CupertinoSwitch depending on size
            scale: 0.7,
            child: Switch.adaptive(
                value: _getOrSetSwitchValue(
                    context: context,
                    isGet: true,
                    pageTitle: widget.screenNameOrPageTitle,
                    pageOption: widget.pageOption
                ),
                activeColor: Color(0xFF7251FE),
                ///* futureImplement: what happens after
                /// changes switch value from false to true and vice versa
                onChanged: (bool val) {

                  _getOrSetSwitchValue(
                    context: context,
                    isGet: false,
                    pageTitle: widget.screenNameOrPageTitle,
                    pageOption: widget.pageOption,
                    newSwitchValue: val,
                  );
                })
        );

        print('Here!');
      }
      /// if :
      /// a. switch value should be configured within the base widget,
      /// b. check mark should be used instead of purple switch and should be
      /// displayed.. and
      /// c. the check mark's boolean value has been set to false
      ///
      /// set specified language option's value to true show check mark
      else if(

          widget.isConfigureSwitchValueFromOriginPage == true &&
          widget.ixrCheckMarkInsteadOfSwitch == true &&
          // /// this last parameter is to ensure that a app settings page(s) that
          // /// uses checkmarks to display which of their options has been set to
          // /// true or false cannot have any of it's options that has already
          // /// been set as true to 'false'..
          widget.switchsValueFromOrigin == true

      ){

        print('got into else if');

        /// set check icon
        widgetToReturn = SizedBox(
          width: 20,
          child: Icon(
              Icons.check,
              color: Color(0xFF7251FE),
              size: 20,
          ),
        );

        print('got out else if');

        /// update pages options bool values..
        _getOrSetSwitchValue(
          context: context,
          pageTitle: widget.screenNameOrPageTitle,
          pageOption: widget.pageOption,
          isGet: false,
          newSwitchValue: widget.switchsValueFromOrigin
        );


      }

      /// if :
      /// a. switch value should be configured within the base widget,
      /// b. check mark should be used instead of purple switch but should not
      ///    be displayed..
      /// c. the check mark's boolean value has been set to false
      ///
      /// set specified language option's value to sizedBox
      else if(
          widget.isConfigureSwitchValueFromOriginPage == true &&
          widget.ixrCheckMarkInsteadOfSwitch == true &&
          widget.switchsValueFromOrigin == false
      ){

          widgetToReturn = SizedBox();
      }

    }
    catch (error){

      throw Exception(
        'Error while choosing whether to use PurpleSwitch or CheckMark.\n'
            "Ensure that the following parameters have been set in the order"
            "below:"
            "1. \n"
            "   isConfigureSwitchValueFromOriginPage = false\n"
            "   ixrCheckMarkInsteadOfSwitch = false\n"
            ""
            "2. \n"
            "   isConfigureSwitchValueFromOriginPage = true\n"
            "   ixrCheckMarkInsteadOfSwitch = true\n"
            "   switchsValueFromOrigin = false"
      );
    }

    return widgetToReturn!;

  }



  /// a method to get or set the switch's value under different circumstances..
  _getOrSetSwitchValue({
    /// BuildContext
    required BuildContext context,
    /// operation type: get or set switch value..
    required bool isGet,
    /// page name or title
    required String pageTitle,
    /// tile's 'title'
    required String pageOption,
    /// new switch value: specify when operation type is set
    bool? newSwitchValue


  }){

    /// where configurations are that of hard coded purple switch, rebuild state
    if (
      widget.isConfigureSwitchValueFromOriginPage == false &&
      widget.ixrCheckMarkInsteadOfSwitch == false
    ){

      setState(() {

      });

    }

    /// if it's a get operation..
    if (isGet == true){

      /// set switch's value (_switchsValue) to switchValueFromOrigin if
      /// isConfigureSwitchValueFromOriginPage is true
      if (widget.isConfigureSwitchValueFromOriginPage == true){
        _setSwitchsValueAsSwitchValueFromOrigin();
      }

      /// set switch value manually if isConfigureSwitchValueFromOriginPage is
      /// false.. useful mostly when setting the 'Dark Mode' switch in the
      /// Settings page or screen.. as per design v1
      else if (widget.isConfigureSwitchValueFromOriginPage == false){

        print('retrievedSwitchValue: $_switchsValue');

        /// retrieve switch value with changeNotifierToGetSwitchValueFrom..
        _switchsValue = changeNotifierToRetrieveOrUpdateSwitchValue.
        retrieveSpecificOptionsSwitchValue(
            pageOption: pageOption
        );

        print('retrievedSwitchValueOut: $_switchsValue');

      }

      /// value to be returned
      try{
        return _switchsValue!;
      }
      catch (error){
        throw (Exception('Error: _getSwitchValue method, Purple Switch widget\n'
            'Error returning _switchsValue'));
      }

    }


    else if (isGet == false){


      changeNotifierToRetrieveOrUpdateSwitchValue.updateAppSettings(
        pageOption: pageOption,
        tileValue: newSwitchValue!,
      );

      print('GOT HERE!');

    }

    /// where configurations are that of hard coded purple switch, rebuild state
    if (
    widget.isConfigureSwitchValueFromOriginPage == false &&
        widget.ixrCheckMarkInsteadOfSwitch == false
    ){

      print('set state error');
      setState(() {

      });

    }

  }


  @override
  Widget build(BuildContext context) {

    return _getSwitchOrCheckMark();
  }
}