import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'pages/load_first.dart';

import 'pages/welcome_two.dart';
import 'pages/onboarding_two.dart';
import 'pages/onboarding_three.dart';
import 'pages/onboarding_six.dart';
import 'pages/verify.dart';
import 'pages/verify_id.dart';
import 'pages/verification_by_passport.dart';
import 'pages/settings_five_one.dart';
import 'pages/home_sending_four.dart';
import 'pages/home_sending_six.dart';
import 'pages/home_sending_nine.dart';
import 'pages/home_sending_sixteen_bottom_modal_sheet.dart';
import 'pages/home_sending_twenty_three.dart';
import 'pages/account_one_account_five.dart';
import 'pages/app_bar_correction/home_link_card_one.dart';

/// providers
import 'providers/device_dimensions.dart';
import 'providers/other_app_settings.dart';

main(){

  runApp(Fuse());
}

class Fuse extends StatelessWidget{

  @override
  Widget build(BuildContext context){

    return MultiProvider(

        providers: [

          ChangeNotifierProvider(
            create: (ctx) => SecuritySettings(),
          ),

          ChangeNotifierProvider(
            create: (ctx) => NotificationsSettings(),
          ),

          ChangeNotifierProvider(
            create: (ctx) => LanguageSettings(),
          ),

          ChangeNotifierProvider(
            create: (ctx) => SettingsPageSettings(),
          ),

          ChangeNotifierProvider(
              create: (ctx) => DeviceDimensions(),
          )
        ],

      child: MaterialApp(
      title: 'Fuse',
      theme: ThemeData(
          fontFamily: 'SF-Pro'
      ),

      /// futureImplement: proper page(s) to be shown depending on
      /// newly downloaded status,
      /// registration status,
      /// app minimized before or after login
      /// app closed (reaction for registered user, new user)
      home: LoadFirst(),
        /// LIST OF PAGES
        ///
        /// -> Load first to access page dimensions. Then, use CTRL + S only to
        ///  access other pages properly or with their dimensions..
        // LoadFirst()✅1
        /// Use CTRL + S only to access the pages below properly or with their
        /// dimensions!
        // WelcomeTwo()✅2
        // OnBoardingTwo()✅3
        // OnBoardingSix()✅4
        // OnBoardingThree()✅5
        // AccountOneAccountFive()✅6
        // Verify()✅7
        // VerifyByPassport()✅8
        // VerifyID()✅9
        // HomeSendingSix()✅10
        // HomeSendingNine()✅11
        // HomeSendingFour()✅12
        // HomeSendingTwentyThree()✅13
        // HomeSendingSixteen()✅14
        // SettingsFiveOne()✅15

      // routes: {
      //   // '/' : (ctx) => SplashScreen(),
      //   'WelcomeOne' : (ctx) => WelcomeOne(),
      //   'WelcomeTwo' : (ctx) => WelcomeTwo()
      // },
    ));

  }
}




















