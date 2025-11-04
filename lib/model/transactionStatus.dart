import 'package:flutter/material.dart';

class TransactionStatus{

  TransactionStatus({
    required this.id,
    required this.status, // = 'error!',
    required this.fontColor, //  = const Color(0xFFDBF9FF),
    required this.boxColor //  = const Color(0xFF1D90A7)
  });

  final double id;
  late final String status;
  late final Color fontColor;
  late final Color boxColor;

}