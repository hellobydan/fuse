import 'package:flutter/material.dart';

/// to retrieve the size (width and height) of the charity organization's name
/// (string) -> code source : https://stackoverflow.com/questions/52659759/
/// how-can-i-get-the-size-of-the-text-widget-in-flutter..
Size textSize({
  required String text,
  required TextStyle style,
  double maxWidth = 139
}) {
  final TextPainter textPainter = TextPainter(
    text: TextSpan(
        text: text,
        style: style
    ),
    maxLines: 1,
    textDirection: TextDirection.ltr,
  )
    ..layout(minWidth: 0, maxWidth: maxWidth);

  // print("textPainter.text: ${textPainter.text}");
  // print('textPainter.size: ${textPainter.textScaleFactor}');

  return textPainter.size;
}