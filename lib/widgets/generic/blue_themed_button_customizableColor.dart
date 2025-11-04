import 'package:flutter/material.dart';

/// blue branded button (color is customizable by setting the left and right
/// gradient colors equal to Colors.transparent) that spans the full width of
/// a user's device screen i.e a blue branded (themed) button that has infinite
/// (double.infinity) width
class FullWidthBlueThemedButtonCustomizable extends StatelessWidget {
  const FullWidthBlueThemedButtonCustomizable({
    Key? key,
    required this.buttonText,
    required this.heightToApplyToButton,
    required this.marginTopToApplyToButton,
    this.textSize = 13,
    this.marginRightToApplyToButton = 0,
    this.widthToApplyToButton = double.infinity,
    this.onPressedFunc,
    this.borderWidth = 1,
    this.borderColor = Colors.transparent,
    this.buttonTextColor = Colors.white,
    this.linearGradientLeftColor = const Color(0xFF7557FF),
    this.linearGradientRightColor = const Color(0xFF4651FF),
  }) : super(key: key);

  final String buttonText;
  final double heightToApplyToButton;
  final double widthToApplyToButton;
  final double textSize;
  final double marginTopToApplyToButton;
  final double marginRightToApplyToButton;
  final Function()? onPressedFunc;
  final double borderWidth;
  final Color borderColor;
  final Color buttonTextColor;
  final Color linearGradientLeftColor;
  final Color linearGradientRightColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widthToApplyToButton,
      height: heightToApplyToButton,
      margin: EdgeInsets.only(
          top: marginTopToApplyToButton,
          right: marginRightToApplyToButton
      ),
      decoration: BoxDecoration(
          border: Border.all(
              color: borderColor,
              width: borderWidth
          ),
          borderRadius: BorderRadius.all(Radius.circular(16)),
          gradient: LinearGradient(
              colors: [linearGradientLeftColor, linearGradientRightColor],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight
          )
      ),
      child: ElevatedButton(
          onPressed: onPressedFunc,
          style: ButtonStyle(
              elevation: MaterialStateProperty.all(0),
              backgroundColor: MaterialStateProperty.all(
                  Colors.transparent
              ),
              minimumSize: MaterialStateProperty.all(
                  Size(double.infinity, 0)
              )
          ),
          child: Text(
              buttonText,
              style: TextStyle(
                  fontSize: textSize,
                  color: buttonTextColor,
                overflow: TextOverflow.clip,
              ),
            softWrap: false,
            ),
          )
    );
  }
}


class TwoBlueThemedButtonsSideBySide extends StatelessWidget{

  const TwoBlueThemedButtonsSideBySide({
    Key? key,
    required this.buttonOneText,
    required this.buttonTwoText,
    required this.heightToApplyToButtonOne,
    required this.heightToApplyToButtonTwo,
    required this.marginTopToApplyToBothButtons,
    this.marginRightToApplyToButton = 0,
    this.widthToApplyToButtonOne = double.infinity,
    this.widthToApplyToButtonTwo = double.infinity,
    this.onPressedFuncButtonOne,
    this.onPressedFuncButtonTwo,
    this.borderColorButtonOne = Colors.transparent,
    this.borderColorButtonTwo = Colors.transparent,
    this.buttonTextColorButtonOne = Colors.white,
    this.buttonTextColorButtonTwo = Colors.white,
    this.linearGradientLeftColorButtonOne = const Color(0xFF7557FF),
    this.linearGradientLeftColorButtonTwo = const Color(0xFF7557FF),
    this.linearGradientRightColorButtonOne = const Color(0xFF4651FF),
    this.linearGradientRightColorButtonTwo = const Color(0xFF4651FF)
  }) : super(key: key);

  final String buttonOneText;
  final String buttonTwoText;
  final double heightToApplyToButtonOne;
  final double heightToApplyToButtonTwo;
  final double widthToApplyToButtonOne;
  final double widthToApplyToButtonTwo;
  final double marginTopToApplyToBothButtons;
  final double marginRightToApplyToButton;
  final Function()? onPressedFuncButtonOne;
  final Function()? onPressedFuncButtonTwo;
  final Color borderColorButtonOne;
  final Color borderColorButtonTwo;
  final Color buttonTextColorButtonOne;
  final Color buttonTextColorButtonTwo;
  final Color linearGradientLeftColorButtonOne;
  final Color linearGradientLeftColorButtonTwo;
  final Color linearGradientRightColorButtonOne;
  final Color linearGradientRightColorButtonTwo;

  @override
  Widget build(BuildContext context) {

    return Container(
      child: Row(
        children: [

          FullWidthBlueThemedButtonCustomizable(
            buttonText: buttonOneText,
            heightToApplyToButton: heightToApplyToButtonOne,
            marginTopToApplyToButton: marginTopToApplyToBothButtons,
            onPressedFunc: onPressedFuncButtonOne,
            linearGradientLeftColor: linearGradientLeftColorButtonOne,
            linearGradientRightColor: linearGradientRightColorButtonOne,
            buttonTextColor: buttonTextColorButtonOne,
            widthToApplyToButton: widthToApplyToButtonOne,
            borderColor: borderColorButtonOne,
          ),

          FullWidthBlueThemedButtonCustomizable(
            buttonText: buttonTwoText,
            heightToApplyToButton: heightToApplyToButtonTwo,
            marginTopToApplyToButton: marginTopToApplyToBothButtons,
            onPressedFunc: onPressedFuncButtonTwo,
            linearGradientLeftColor: linearGradientLeftColorButtonTwo,
            linearGradientRightColor: linearGradientRightColorButtonTwo,
            buttonTextColor: buttonTextColorButtonTwo,
            widthToApplyToButton: widthToApplyToButtonTwo,
            borderColor: borderColorButtonTwo,
          ),

        ],
      )
    );
  }
}