import 'dart:ui';

import 'package:flutter/material.dart';

/// Modal Bottom sheet
Future<dynamic>modalBottomSheet({
  required BuildContext context,
  required double heightToApplyToBottomModalSheet,
  required Widget modalBottomSheetsPage
  }
    ){


  ///* futureImplement: if (hasCompletedTransaction?) {transactionCompleteModalBottomSheet}

  return showModalBottomSheet(
      barrierColor: Colors.transparent,
      constraints: BoxConstraints.expand(
          height: heightToApplyToBottomModalSheet
      ),
      context: context,
      builder: (ctx){

        return BackdropFilter(
            filter: ImageFilter.blur(
                sigmaX: 3.5,
                sigmaY: 3.5
            ),
            child: modalBottomSheetsPage
        );

      });
}