import 'package:flutter/material.dart';

import '../more/text_field_custom.dart';


/// One Text Field with OneHeading
class OneTextFieldWithOneHeading extends StatelessWidget {
  const OneTextFieldWithOneHeading({
    Key? key,
    this.marginTopForThisField = 0,
    this.marginRightForThisField = 0,
    this.marginTopForEachTextFormField = 0,
    this.width = double.infinity,
    this.heading = 'heading',
    this.textFormFieldsText = 'title',
    this.floatingLabelBehavior = FloatingLabelBehavior.always,
  }) : super(key: key);

  final double marginTopForThisField;
  final double marginRightForThisField;
  /// name with the keyword 'each' to account for use of this widget within
  /// 'Two Text Fields with Two headings' widget..
  final double marginTopForEachTextFormField;
  final double width;
  final String heading;
  final String textFormFieldsText;
  final FloatingLabelBehavior floatingLabelBehavior;

  @override
  Widget build(BuildContext context) {

    /// Contained Column of header and text field
    return Container(
      width: width,
      margin: EdgeInsets.only(
          top: marginTopForThisField,
          right: marginRightForThisField
      ),
      child: Column(
        children: [

          Container(
            width: width,
            child: Text(
              heading,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
              textAlign: TextAlign.left,
            ),
          ),

          TextFieldCustom(
              marginTop: marginTopForEachTextFormField,
              labelText: textFormFieldsText,
              floatingLabelBehavior: floatingLabelBehavior

          ),

        ],
      ),
    );
  }
}


/// Two Text Fields with Two Headings
class TwoTextFieldWithTwoHeadings extends StatelessWidget {

  TwoTextFieldWithTwoHeadings({
    required this.marginTopForAllFields, // both field's margin top
    required this.marginTopForEachTextFormField,
    required this.widthFieldOne,
    required this.widthFieldTwo,
    required this.marginRightForFirstField,
    this.headingOne = 'heading',
    this.headingTwo = 'heading',
    this.firstTextFormFieldsText = 'Title One',
    this.secondTextFormFieldsText = 'Title Two',
    this.floatingLabelBehavior = FloatingLabelBehavior.always,
  });

  final double marginTopForAllFields;
  final double marginRightForFirstField;
  final double marginTopForEachTextFormField;
  final double widthFieldOne;
  final double widthFieldTwo;
  final String headingOne;
  final String headingTwo;
  final String firstTextFormFieldsText;
  final String secondTextFormFieldsText;
  final FloatingLabelBehavior floatingLabelBehavior;

  @override
  Widget build(BuildContext context) {

    return Row(
      children: [

        /// first Text Field - a heading and a text field widget..
        OneTextFieldWithOneHeading(
            marginTopForThisField: marginTopForAllFields,
            marginRightForThisField: marginRightForFirstField,
            marginTopForEachTextFormField: marginTopForEachTextFormField,
            width: widthFieldOne,
            heading: headingOne,
            textFormFieldsText: firstTextFormFieldsText,
            floatingLabelBehavior: floatingLabelBehavior

        ),

        /// second Text Field - a heading and a text field widget..
        OneTextFieldWithOneHeading(
            marginTopForThisField: marginTopForAllFields,
            marginTopForEachTextFormField: marginTopForEachTextFormField,
            width: widthFieldTwo,
            heading: headingTwo,
            textFormFieldsText: secondTextFormFieldsText,
            floatingLabelBehavior: floatingLabelBehavior
        ),

      ],
    );
  }
}