import 'package:flutter/material.dart';

/// This widget hold a 'flexible' pair that's meant to foster an aligned |
/// aesthetic display of the title and subtitle of a notification
class StringAndOtherStringContentOrOtherWidgetFlexiblePair extends StatelessWidget {
  const StringAndOtherStringContentOrOtherWidgetFlexiblePair({
    Key? key,
    required this.firstString,
    this.notificationOtherString = 'specify other string',
    this.fontSizeFirstString = 16,
    /// useful only if the pair is a title and other string pair
    this.fontSizeOtherString = 16,
    /// specify only if you'd like a title and other widget pair
    /// i.e replace string content with another widget as the second member of
    /// the pair..
    this.otherWidget,
  }) : super(key: key);

  final String firstString;
  final String notificationOtherString;
  final double fontSizeFirstString;
  final double fontSizeOtherString;
  final Widget? otherWidget;


  /// get the second member of the pair
  get secondMember{

    Widget widgetToReturn = Text('error getting second member');
    if (otherWidget == null){
      widgetToReturn = Flexible(
          fit: FlexFit.tight,
          flex: 29,
          child: Text(
            notificationOtherString,
            style: TextStyle(
                fontSize: fontSizeOtherString
            ),
            textAlign: TextAlign.left,
          )
      );
    }
    else if (otherWidget != null){
      widgetToReturn = Flexible(
          fit: FlexFit.tight,
          flex: 42,
          child: otherWidget!
      );
    }

    return widgetToReturn;
  }

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
            fit: FlexFit.tight,
            flex: 110,
            child: Text(
              firstString,
              style: TextStyle(
                  fontSize: fontSizeFirstString
              ),
            )
        ),

        secondMember

      ],
    );
  }
}