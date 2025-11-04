import 'package:flutter/material.dart';

/// Text Heading and Subtitle Field
/// One text subtitle with One heading
class OneTextSubtitleWithOneHeadingWidget extends StatelessWidget {
  const OneTextSubtitleWithOneHeadingWidget({
    Key? key,
    this.marginTopForThisField = 0,
    this.marginRightForThisField = 0,
    this.marginLeftForThisField = 0,
    this.marginTopForEachSubtitle = 0,
    this.width = double.infinity,
    this.heading = 'heading',
    this.subtitleText = 'enter text',
    this.fontSizeHeading = 12,
    this.fontSizeSubtitle = 18,
    this.fontColorHeading,
    this.fontColorSubtitle,
    this.maxLinesHeading,
    this.textAlignSubtitle = TextAlign.left
  }) : super(key: key);

  final double marginTopForThisField;
  final double marginRightForThisField;
  final double marginLeftForThisField;
  final double marginTopForEachSubtitle;
  final double width;
  final String heading;
  final String subtitleText;
  final double fontSizeHeading;
  final double fontSizeSubtitle;
  final Color? fontColorHeading;
  final Color? fontColorSubtitle;
  final int? maxLinesHeading;
  final TextAlign textAlignSubtitle;

  @override
  Widget build(BuildContext context) {

    /// Contained Column of header and text field
    return Container(
      // color: Colors.lightBlueAccent,
      width: width,
      margin: EdgeInsets.only(
          top: marginTopForThisField,
          right: marginRightForThisField,
          left: marginLeftForThisField
      ),
      child: Column(
        children: [

          /// Heading
          Container(
            // color: Colors.redAccent,
            width: width,
            child: Text(
              heading,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: fontSizeHeading,
                color: fontColorHeading
              ),
              textAlign: TextAlign.left,
              maxLines: maxLinesHeading,
            ),
          ),

          /// subtitle or message
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(
                top: marginTopForEachSubtitle
            ),
            child: Text(
                subtitleText,
              style: TextStyle(
                fontSize: fontSizeSubtitle,
                color: fontColorSubtitle
              ),
              textAlign: textAlignSubtitle,
            )
          ),

        ],
      ),
    );
  }
}


/// Two Text Subtitles with Two Headings
class TwoTextSubtitlesWithTwoHeadingsWidget extends StatelessWidget {

  TwoTextSubtitlesWithTwoHeadingsWidget({
    required this.marginTopForAllFields, // both field's margin top
    required this.marginTopForEachSubtitle,
    required this.widthFieldOne,
    required this.widthFieldTwo,
    required this.marginRightForFirstField,
    this.marginLeftForFirstField = 0,
    this.headingOne = 'heading',
    this.headingTwo = 'heading',
    this.subtitleTextOne = 'Title One',
    this.subtitleTextTwo = 'Title Two',
  });

  final double marginTopForAllFields;
  final double marginRightForFirstField;
  final double marginLeftForFirstField;
  final double marginTopForEachSubtitle;
  final double widthFieldOne;
  final double widthFieldTwo;
  final String headingOne;
  final String headingTwo;
  final String subtitleTextOne;
  final String subtitleTextTwo;

  @override
  Widget build(BuildContext context) {

    return Row(
      children: [

        /// first Text Spot - a heading and a sub title widget..
        OneTextSubtitleWithOneHeadingWidget(
            marginTopForThisField: marginTopForAllFields,
            marginTopForEachSubtitle: marginTopForEachSubtitle,
            marginLeftForThisField: marginLeftForFirstField,
            marginRightForThisField: marginRightForFirstField,
            width: widthFieldOne,
            heading: headingOne,
            subtitleText: subtitleTextOne,

        ),

        /// second Text Spot - a heading and a sub title widget..
        OneTextSubtitleWithOneHeadingWidget(
            marginTopForThisField: marginTopForAllFields,
            marginTopForEachSubtitle: marginTopForEachSubtitle,
            width: widthFieldTwo,
            heading: headingTwo,
            subtitleText: subtitleTextTwo,
        ),

      ],
    );
  }
}