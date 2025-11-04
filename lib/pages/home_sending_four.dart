import 'dart:ui';

import 'package:flutter/material.dart';
import '../providers/device_dimensions.dart';

import 'package:provider/provider.dart';

import 'home_sending_sixteen_bottom_modal_sheet.dart';

import '../widgets/generic/blue_themed_button_customizableColor.dart';
import '../widgets/generic/text_fields_with_headings.dart';
import '../widgets/generic/modal_bottom_sheet.dart';

///* 'Enter organization's details ' Page
class HomeSendingFour extends StatelessWidget{

  /// as is
  double heightOfDeviceScreen = 0;
  double widthOfDeviceScreen = 0;

  /// padding to apply to this screen | page
  double paddingLeftAndRight = 0;

  /// height to apply to 'continue' button
  double heightToApplyToContinueButton = 0;

  /// height of TextFormFields' Form..
  double heightOfForm = 0;


  /// ratio to apply for elements (in order) when calculating each element's
  /// margin top. source : design v1
  double marginTopRatioForEnterRecipientDetailsTitle = 0.123152709;
  double marginTopRatioForEnterRecipientDetailsSubMessage = 0.02955665;
  double marginTopRatioForRecipientsNameField = 0.039408867;
  double marginTopRatioContinueButton = 0.11658867; //

  /// ratio to apply when calculating each text field's margin-top
  double marginTopRatioForEachTextField = 0.01046798;

  /// ratio to apply when calculating the height of 'pay' button
  /// .. source : design v1
  double ratioHeightOfContinueButton = 0.068965517;

  /// ratio to apply when calculating the height of form..
  double ratioHeightOfForm = 0.6; // 0.6881157635


  /// margin to apply to each element (in order)
  double marginTopForEnterRecipientDetailsTitle = 0;
  double marginTopForEnterRecipientDetailsSubMessage = 0;
  double marginTopForRecipientsNameField = 0;
  double marginTopForContinueButton = 0;

  /// each Text field's margin-top
  double marginTopForEachTextField = 0;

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

    marginTopForEnterRecipientDetailsTitle
    = marginTopRatioForEnterRecipientDetailsTitle * heightOfDeviceScreen;

    marginTopForEnterRecipientDetailsSubMessage
    = marginTopRatioForEnterRecipientDetailsSubMessage * heightOfDeviceScreen;

    marginTopForRecipientsNameField =
        marginTopRatioForRecipientsNameField * heightOfDeviceScreen;


    marginTopForContinueButton = marginTopRatioContinueButton * heightOfDeviceScreen;

    marginTopForEachTextField =
        marginTopRatioForEachTextField * heightOfDeviceScreen;

    /// extra(s): retrieve padding left and right
    paddingLeftAndRight =
        deviceDimensionsProvider.getPaddingLeftAndRightForAllPages();

    /// HEIGHTS
    /// height to apply to the 'Continue' Button
    heightToApplyToContinueButton = ratioHeightOfContinueButton * heightOfDeviceScreen;

    /// height of TextFormFields' Form..
    heightOfForm = ratioHeightOfForm * heightOfDeviceScreen;

    /// WIDTHS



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

    print('marginTopRatioForEnterRecipientDetailsTitle: $marginTopRatioForEnterRecipientDetailsTitle');
    print('heightOfDeviceScreen: $heightOfDeviceScreen');

    return Scaffold(
        appBar: null,
        backgroundColor: Color(0xFFFFFFFF),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: paddingLeftAndRight),
          child: Column(
              children: [

                /// 'Enter recipient's details' Message
                Container(
                    margin: EdgeInsets.only(top: marginTopForEnterRecipientDetailsTitle),
                    alignment: Alignment.centerLeft,
                    // width: double.infinity,
                    // color: Colors.black,
                    child: Text(
                      "Enter recipient's details",
                      style: TextStyle(
                        fontFamily: 'SF-Pro',
                        fontWeight: FontWeight.w400,
                        fontSize: 18,
                      ),
                      softWrap: true,
                    )
                ),

                /// 'Enter recipient's details' SubMessage
                Container(
                  margin: EdgeInsets.only(top: marginTopForEnterRecipientDetailsSubMessage),
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Provide the details of the person you want to send '
                        'money to.',
                    style: TextStyle(
                      fontFamily: 'SF-Pro',
                      fontWeight: FontWeight.w100,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.left,
                  ),

                ),

                ///* futureImplement:
                /// 1. GlobalKey, & Focus Node
                /// 2. saveInput correspondence for each text form filed
                /// 3. Validator (correspondence) methods

                Container(
                  height: heightOfForm,
                  margin: EdgeInsets.only(
                      top:marginTopForRecipientsNameField
                  ),
                  child: SingleChildScrollView(
                    child: Form(
                      child: Column(
                        children: [

                          ///* futureImplement: saveInput & validator
                          /// 'Recipient's Name' text field
                          OneTextFieldWithOneHeading(
                              marginTopForEachTextFormField: marginTopForEachTextField,
                              heading: "Recipient Email",
                              textFormFieldsText: 'Email Address',
                              floatingLabelBehavior: FloatingLabelBehavior.never
                          ),

                          ///* futureImplement: saveInput & validator
                          /// 'Account Number' text field
                          OneTextFieldWithOneHeading(
                              marginTopForThisField: marginTopForRecipientsNameField,
                              marginTopForEachTextFormField: marginTopForEachTextField,
                              heading: "Account Number",
                              textFormFieldsText: '01100XXXX',
                              floatingLabelBehavior: FloatingLabelBehavior.never
                          ),

                          ///* futureImplement: saveInput & validator
                          /// 'Full Name of the account holder' text field
                          OneTextFieldWithOneHeading(
                              marginTopForThisField: marginTopForRecipientsNameField,
                              marginTopForEachTextFormField: marginTopForEachTextField,
                              heading: "Full Name of the account holder",
                              textFormFieldsText: 'Full Name',
                              floatingLabelBehavior: FloatingLabelBehavior.never
                          ),

                          ///* futureImplement: DropDown Menu
                          /// 'Bank Name' text field
                          OneTextFieldWithOneHeading(
                              marginTopForThisField: marginTopForRecipientsNameField,
                              marginTopForEachTextFormField: marginTopForEachTextField,
                              heading: "Bank Name",
                              textFormFieldsText: "Enter bank's name",
                              floatingLabelBehavior: FloatingLabelBehavior.never
                          ),

                          ///* futureImplement: a.DropDown Menu, b. .. also
                          /// requesting for the recipient's country is not
                          /// necessary since the recipient's currency can be
                          /// used to deduce the his | her country.. the best
                          /// solution is to display with the recipient's
                          /// country within this textfield and ensure that this
                          /// textfield is disabled at the same time..
                          ///
                          /// 'Recipient's Country' text field
                          OneTextFieldWithOneHeading(
                              marginTopForThisField: marginTopForRecipientsNameField,
                              marginTopForEachTextFormField: marginTopForEachTextField,
                              heading: "Recipient's Country",
                              textFormFieldsText: "Enter recipient's country",
                              floatingLabelBehavior: FloatingLabelBehavior.never
                          ),

                          ///* futureImplement: DropDown Menu, (.. also, may not
                          /// be necessary to request for the receiving
                          /// recipient's city, confirm..)
                          /// 'Recipient's City' text field
                          OneTextFieldWithOneHeading(
                              marginTopForThisField: marginTopForRecipientsNameField,
                              marginTopForEachTextFormField: marginTopForEachTextField,
                              heading: "Recipient's City",
                              textFormFieldsText: "Enter recipient's city",
                              floatingLabelBehavior: FloatingLabelBehavior.never
                          ),

                          ///* futureImplement: DropDown Menu with 'Other'* option
                          /// 'Other'* should enable users specify reason by text
                          /// 'Reason for Transfer' text field..
                          OneTextFieldWithOneHeading(
                              marginTopForThisField: marginTopForRecipientsNameField,
                              marginTopForEachTextFormField: marginTopForEachTextField,
                              heading: "Reason for Transfer",
                              textFormFieldsText: "Enter the reason for this transaction",
                              floatingLabelBehavior: FloatingLabelBehavior.never
                          ),

                        ],
                      ),
                    ),
                  ),
                ),

                ///* futureImplement: navigator.of(context),
                /// 'CONTINUE' button
                FullWidthBlueThemedButtonCustomizable(
                  buttonText: 'CONTINUE',
                  onPressedFunc: () => {},
                  heightToApplyToButton: heightToApplyToContinueButton,
                  marginTopToApplyToButton: marginTopForRecipientsNameField,
                ),

              ]
          ),
        )
    );

  }
}