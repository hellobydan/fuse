import 'package:flutter/material.dart';

/// Status Widget
class statusContained extends StatelessWidget {
  const statusContained({
    Key? key,
    required this.heightOfVerificationStatusContainer,
    required this.widthOfVerificationStatusContainer,
    required this.marginLeftVerificationStatusContainer,
    required this.status,
    this.paddingLeftAndRight = 0,
    this.fontColor = Colors.black,
    this.boxColor = const Color(0xFFE4F6F9),

  }) : super(key: key);

  final double heightOfVerificationStatusContainer;
  final double widthOfVerificationStatusContainer;
  final double marginLeftVerificationStatusContainer;
  final String status;
  final double paddingLeftAndRight;
  final Color boxColor;
  final Color fontColor;

  @override
  Widget build(BuildContext context) {

    print('paddingLeftAndRight: $paddingLeftAndRight');


    return Container(
      height: heightOfVerificationStatusContainer,
      width: paddingLeftAndRight == 0 ? widthOfVerificationStatusContainer : null,
      margin: EdgeInsets.only(
          left: marginLeftVerificationStatusContainer
      ),
      padding: paddingLeftAndRight == 0 ? null : EdgeInsets.symmetric(
          horizontal: paddingLeftAndRight
      ),
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: boxColor,
          borderRadius: BorderRadius.circular(36)
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10,
          color: fontColor
          // color: Colors.black
        ),
      ),
    );
  }
}