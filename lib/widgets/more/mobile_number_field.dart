import 'package:flutter/material.dart';

import 'container_with_decoration_customizable.dart';
import 'text_field_custom.dart';

/// Mobile Number Field;
/// currency country's symbol and text field
class MobileNumberField extends StatelessWidget {
  const MobileNumberField({
    Key? key,
    required this.marginTopForMobileNumberTextField,
    required this.marginRightForCurrencySymbolContainer,
    required this.heightOfCurrencySymbolContainer,
    required this.widthOfCurrencySymbolContainer,
    required this.widthOfMobileTextField,
  }) : super(key: key);

  final double marginTopForMobileNumberTextField;
  final double marginRightForCurrencySymbolContainer;
  final double heightOfCurrencySymbolContainer;
  final double widthOfCurrencySymbolContainer;
  final double widthOfMobileTextField;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: marginTopForMobileNumberTextField,
      ),
      child: Row(

        children: [

          ///* futureImplement: Country's Symbol to correspond
          /// with country the mobile number entered into the
          /// mobile number text field is (was) issued (in)
          /// from..
          /// Currency Country's Symbol Container
          ContainerWithDecorationCustomizable(
            margin: EdgeInsets.only(
              right: marginRightForCurrencySymbolContainer,
            ),
            height: heightOfCurrencySymbolContainer,
            width: widthOfCurrencySymbolContainer,
            childWidget: Image.asset(
                'assets/images/onboarding_one/flag_uk.png'
            ),
          ),

          ///* futureImplement: saveInput & validator,
          /// Mobile Number Text Field
          TextFieldCustom(
              width: widthOfMobileTextField,
              height: heightOfCurrencySymbolContainer,
              // zero 'cos it has already been implemented in ancestor container
              marginTop: 0,
              labelText: 'Mobile Number'
          ),



        ],
      ),
    );
  }
}