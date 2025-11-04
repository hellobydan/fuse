import 'package:flutter/material.dart';

/// LogoAndTextPairWidget: can be used to specify which country money will be
/// sent or donated to OR the country of the recipient..
class LogoAndTextPairWidget extends StatelessWidget {
  const LogoAndTextPairWidget({
    Key? key,
    required this.logoImageAddress,
    required this.text,
    this.textContentsWidth = 159, // manually obtained through observation..
    /// this variable's necessary to increase the width of the 'text'  if
    /// this widget is used as a heading..
    this.isHeading = false,
    this.fontColor
  }) : super(key: key);

  final bool isHeading;
  final String logoImageAddress;
  final String text;
  final double textContentsWidth;
  final Color? fontColor;

  //
  // double? get recalculateTextContentsWidth{
//
  //   double? widthToReturn = textContentsWidth;
//
  //   if (textContentsWidth < 160){
  //     widthToReturn = null;
  //   }
//
  //   return widthToReturn;
  // }



  @override
  Widget build(BuildContext context) {


    print('widget.textContentsWidth : ${textContentsWidth}');


    return Row(
      children: [

        /// Logo
        SizedBox(
          child: Image.asset(
            logoImageAddress,
            width: 19,
            height: 15,
          ),
        ),

        /// Text
        Padding(
          padding: EdgeInsets.only(
              left: 11
          ),
          child: SizedBox(
            // color: Colors.lightBlueAccent,
            /// Where text parameter's value is between 19 and 21 characters
            /// or has been truncated to that number of characters, null value
            /// suits all use cases of this widget within this app..
            width: null,
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis, // for cosmetic reasons..

            )
          ),
        ),

      ],
    );
  }
}