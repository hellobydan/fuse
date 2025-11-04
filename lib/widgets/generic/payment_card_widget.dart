import 'package:flutter/material.dart';

/// Payment Card Widget.. Large Payment Card | Payment Card in Focus
class PaymentCardWidget extends StatelessWidget {
  const PaymentCardWidget({
    required this.cardImageAssetAddress,
    required this.marginRight,
    Key? key,
  }) : super(key: key);

  final String cardImageAssetAddress;
  final double marginRight;

  @override
  Widget build(BuildContext context) {
    return Card(
        elevation: 0,
        semanticContainer: true,
        margin: EdgeInsets.only(top: 0, left: 0, bottom: 0, right: marginRight),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18)
        ),
        // padding: EdgeInsets.all(0),
        // width: double.infinity,
        // color: Colors.black,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(13),
          child: Image.asset(
              cardImageAssetAddress
          ),
        )
    );
  }
}