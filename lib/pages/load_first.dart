import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/device_dimensions.dart';

/// Makes Dimensions available to the Provider
class LoadFirst extends StatelessWidget{

  ///* moveOutsideCopy??
  double _widthOfLogoForSplashScreen = 0;

  /// ratio to apply for when calculating all pages, universal or generic,
  /// padding right | left i.e padding right and left for all pages..
  double paddingLeftAndRightRatioForAllPages = 0.096;

  /// This method:
  /// 1. gets and saves the dimensions of different areas of the user's screens
  /// 2. gets the ideal width of the logo (image) for the | this splash screen
  /// and saves it..
  Future<bool> _calculateAndForwardDeviceAndElementDimensions(context){

    ///* optimizeThisCode

    /// PART ONE
    /// THIS GETS & SAVES THE DIMENSIONS OF DIFFERENT AREAS OF THE USER'S SCREEN
    // Stopwatch stopwatch = Stopwatch()..start();
    DeviceDimensions _deviceDimensionsProvider =
    Provider.of<DeviceDimensions>(context, listen: false); // changes to the device's dimensions isn't expected after it's been calculated

    /// Checks whether or not the device dimensions have been 'previously'
    /// saved in the user device's local storage
    Future<bool> _hasPreviouslyStoredDimensionsDataInLocalStorageFuture
    = _deviceDimensionsProvider.retrieveDimensionsAndCheckersData();

    Future<bool> _dataDimensionsStorageAndSlashOrRetrievalIsComplete =
    _hasPreviouslyStoredDimensionsDataInLocalStorageFuture.
    then((_hasPreviouslyStoredDimensionsData){

      bool _hasCompletedDimensionsDataStorageAndSlashOrRetrievalProcess = false;
      /// if retrieved string (data) from local storage is empty i.e if device
      /// dimensions data have not previously been saved to local storage,
      /// save such both into device storage as well as within the app..
      /// then retrieve the width of the device screen
      if(!_hasPreviouslyStoredDimensionsData) {

        MediaQueryData mediaQuery = MediaQuery.of(context);
        /// height of the device's screen
        double _heightOfTheDeviceScreen = mediaQuery.size.height;
        /// save height of the device's screen
        _deviceDimensionsProvider.saveHeightOfTheDeviceScreen(_heightOfTheDeviceScreen);
        /// width of the device's screen
        double _widthOfTheDeviceScreen = mediaQuery.size.width;
        /// save width of the device's screen
        _deviceDimensionsProvider.saveWidthOfTheDeviceScreen(_widthOfTheDeviceScreen);
        /// height of the device's status bar
        double _heightOfTheDeviceStatusBar = mediaQuery.padding.top;
        /// save height of the device's status bar
        _deviceDimensionsProvider.
        saveHeightOfTheDeviceStatusBar(_heightOfTheDeviceStatusBar);
        /// height of the device's bottom offset
        double _heightOfTheDeviceBottomOffset = mediaQuery.padding.bottom;
        /// save height of the device's bottom offset
        _deviceDimensionsProvider.
        saveHeightOfTheDeviceBottomOffset(_heightOfTheDeviceBottomOffset);

        /// left and right padding to apply to each and every 'smartphone' page
        double paddingLeftAndRightForAllPages =
            paddingLeftAndRightRatioForAllPages * _widthOfTheDeviceScreen;

        /// save left and right padding to apply to each and every
        /// 'smartphone' page
        _deviceDimensionsProvider.
        savePaddingLeftAndRightForAllPages(paddingLeftAndRightForAllPages);

        /// set that the user's device dimensions have been gotten and saved
        /// set the relevant variable to true
        _deviceDimensionsProvider.setHasGottenAndSavedAppDimensionsCheckerToTrue();

        /// forward the smallest width of the user's device -> To determine what
        /// type of device the user is using
        double shortestWidth = mediaQuery.size.shortestSide;

        _deviceDimensionsProvider.setDeviceType(shortestWidth);

        /// trigger storage of dimensions data and boolean (checkers) above to
        /// local device storage
        _deviceDimensionsProvider.storeDataLocallyToDevice();

        /// PART TWO
        /// GET THE WIDTH OF THE LOGO FOR THE SPLASH SCREEN AND SAVE IT WITHIN
        /// THIS WIDGET

        ///* moveOutsideCopy??: elementDimension (provider)
        /// ideal ratio of logo image's width to width of user's device screen
        /// for the | this splash screen (when logo is placed at center of
        /// device screen (53.55 / 375) i.e logo image's width /  width of
        /// user's device screen -> source : v1 design
        double _logoWidthToScreenWidthRatio = 0.1428;

        ///* optimizeThisCode?? : for more smartphone types? isSmartPhone,
        /// isMiniTab, isLargeTablet??
        /// This is the width of the logo (image) on the splash screen (when placed
        /// at the center)
        _widthOfLogoForSplashScreen = _logoWidthToScreenWidthRatio * _widthOfTheDeviceScreen;

        _hasCompletedDimensionsDataStorageAndSlashOrRetrievalProcess = true;
      }

      /// if retrieved string (data) from local storage is not empty
      /// i.e if device dimensions data have previously been saved to local
      /// storage, save such  both into device storage as well as within the
      /// app.. then retrieve the width of the device screen
      else if(_hasPreviouslyStoredDimensionsData){

        /// PART TWO
        /// GET THE WIDTH OF THE LOGO FOR THE SPLASH SCREEN AND SAVE IT WITHIN
        /// THIS WIDGET

        /// request the width of the user's device
        double _widthOfDeviceScreen = _deviceDimensionsProvider.getWidthOfTheDeviceScreen();
        ///* moveOutsideCopy??: elementDimension (provider)
        /// ideal ratio of logo image's width to width of user's device screen
        /// for the | this splash screen (when logo is placed at center of
        /// device screen (53.55 / 375) i.e logo image's width /  width of
        /// user's device screen -> source : v1 design
        double _logoWidthToScreenWidthRatio = 0.1428;
        ///* optimizeThisCode?? : for more smartphone types? isSmartPhone,
        /// isMiniTab, isLargeTablet??
        /// This is the width of the logo (image) on the splash screen (when placed
        /// at the center)
        _widthOfLogoForSplashScreen = _logoWidthToScreenWidthRatio * _widthOfDeviceScreen;
        _hasCompletedDimensionsDataStorageAndSlashOrRetrievalProcess = true;
      }
      return _hasCompletedDimensionsDataStorageAndSlashOrRetrievalProcess;
    });
    return _dataDimensionsStorageAndSlashOrRetrievalIsComplete;
  }

  @override
  Widget build(BuildContext context){

    print('');
    print('built splash ');

    ///* optimizeThisCode: to load this screen faster, 'you' could:
    /// 1. make this widget stateful and then ensure the future below loads in
    /// a suitable widget lifecycle..
    /// 2. have multiple suitable copies of the logo (image) below with
    /// different and use sizes for different device types and then..
    /// use ternary operators to specify which one of the logo (images)
    /// the | this widget should make use of..

    return Scaffold(
      appBar: null,
      backgroundColor: Color(0xFFFFFFFF),
      body: FutureBuilder(
        future: _calculateAndForwardDeviceAndElementDimensions(context),
        builder: (ctx, dataSnapshot){

          Widget widgetToReturn = BlankPage();

          if(dataSnapshot.connectionState == ConnectionState.waiting){
            widgetToReturn = BlankPage();
            return widgetToReturn;
          }
          else if (dataSnapshot.connectionState == ConnectionState.done){
            widgetToReturn = PageWithCenteredLogo(
                widthOfLogoForSplashScreen: _widthOfLogoForSplashScreen
            );

            return widgetToReturn;
          }

          return widgetToReturn;
      }
      ),
    );

  }
}

class PageWithCenteredLogo extends StatelessWidget {
  const PageWithCenteredLogo({
    Key? key,
    required double widthOfLogoForSplashScreen,
  }) : _widthOfLogoForSplashScreen = widthOfLogoForSplashScreen, super(key: key);

  final double _widthOfLogoForSplashScreen;

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Container(
          child: Text(
            'Load This Page First\n'
                'To Access Dimensions\n'
                'And Avoid Page Crashes',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w700,
            ),
          )
          // child: Image.asset(
          //   'assets/images/splash_screen/logo_splash_screen.png',
          //   width: _widthOfLogoForSplashScreen,
          //   scale: 0.01, // deduced value
          // ),
        )
    );
  }
}

/// a blank page
class BlankPage extends StatelessWidget {
  const BlankPage({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Image.asset(
        'assets/images/splash_screen/logo_splash_screen.png',
        // scale: 0.01, // deduced value
      ),
    );
  }
}