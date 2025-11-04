import 'package:flutter/material.dart';

/// Customizable Container: height, width, margin, border radius, border color
///
class ContainerWithDecorationCustomizable extends StatelessWidget {
  const ContainerWithDecorationCustomizable({
    Key? key,
    this.margin,
    this.height = 0,
    this.width = 0,
    this.borderColor = const Color(0xFFECECEC),
    this.borderWidth = 1,
    this.borderRadius = const BorderRadius.all(Radius.circular(6)),
    this.childWidget = const Text(''),
    this.linearGradientColorBegin = Colors.transparent,
    this.linearGradientColorEnd = Colors.transparent,
    this.linearGradientBegin = Alignment.centerLeft,
    this.linearGradientEnd = Alignment.centerRight
  }) : super(key: key);

  final EdgeInsetsGeometry? margin ;
  final double height ;
  final double width;
  final Color borderColor;
  final double borderWidth;
  final BorderRadiusGeometry borderRadius;
  final Widget childWidget;
  final Color linearGradientColorBegin;
  final Color linearGradientColorEnd;
  final AlignmentGeometry linearGradientBegin;
  final AlignmentGeometry linearGradientEnd;

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: margin,
        height: height,
        width: width,
        decoration: BoxDecoration(
            borderRadius: borderRadius,
            border: Border.all(
                color: borderColor,
                width: borderWidth
            ),
            gradient: LinearGradient(
                colors: ([linearGradientColorBegin, linearGradientColorEnd]),
                begin: linearGradientBegin,
                end: linearGradientEnd
            )
        ),
        child: childWidget
    );
  }
}