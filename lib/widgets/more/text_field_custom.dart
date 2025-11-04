import 'package:flutter/material.dart';

/// Text Field(s) Widget
class TextFieldCustom extends StatelessWidget {
  const TextFieldCustom({
    Key? key,
    this.marginTop = 0 ,
    this.marginRight = 0,
    this.labelText = '',
    this.height = 60,
    this.width = double.infinity,
    this.textAlignment = TextAlign.left,
    this.showCursor = true,
    this.focusedColor = const Color(0xFF4651FF), // Color(0xFFECECEC)
    this.floatingLabelBehavior = FloatingLabelBehavior.always
  }) : super(key: key);

  final double marginTop;
  final double marginRight;
  final String labelText;
  final double height;
  final double width;
  final TextAlign textAlignment;
  final bool showCursor;
  final Color focusedColor;
  final FloatingLabelBehavior floatingLabelBehavior;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      margin: EdgeInsets.only(
          top: marginTop,
          right: marginRight
      ),

      /// TextFormField
      child: TextFormField(
        textAlign: textAlignment,
        showCursor: showCursor,
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: TextStyle(
              fontWeight: FontWeight.w100,
              fontSize: 12
          ),

          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(6)),
              borderSide: BorderSide(
                  color: Colors.grey.withOpacity(.32)// Color(0xFFECECEC),
              )
          ),

          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(6)),
              borderSide: BorderSide(
                  color: focusedColor // Color(0xFFECECEC)
              )
          ),

          /// preventing floating; label text
          floatingLabelBehavior: floatingLabelBehavior,



        ),
      ),
    );
  }
}