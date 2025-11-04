import 'package:flutter/material.dart';

class HeadingAndDetailsPairWidget extends StatelessWidget{

  HeadingAndDetailsPairWidget({
    required this.heading,
    required this.details,
    required this.marginTopOfWidget,
    required this.marginTopDetails,
    this.fontSizeHeading = 12,
    this.fontWeightHeading = FontWeight.normal,
    this.fontSizeDetails = 15,
    this.fontWeightDetails = FontWeight.normal,
    this.headingsFontColor = const Color(0xFF383838),
    this.detailsFontColor = const Color(0xFF707070),
  });

  final String heading;
  final String details;
  final double marginTopOfWidget;
  final double marginTopDetails;
  final double fontSizeHeading;
  final FontWeight fontWeightHeading;
  final double fontSizeDetails;
  final FontWeight fontWeightDetails;
  final Color headingsFontColor;
  final Color detailsFontColor;

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: EdgeInsets.only(
          top: marginTopOfWidget
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Heading
          Text(
            heading,
            style: TextStyle(
              fontSize: fontSizeHeading,
              color: headingsFontColor
            ),
          ),

          /// Details
          Padding(
            padding: EdgeInsets.only(
                top: marginTopDetails
            ),
            child: Text(
              details,
              style: TextStyle(
                fontSize: fontSizeDetails,
                fontWeight: FontWeight.normal,
                color: detailsFontColor
              ),
            )

          )

        ],
      ),
    );
  }

}