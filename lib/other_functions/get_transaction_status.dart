import 'package:flutter/material.dart';

import '../data/pretend_transactions_database.dart';

import '../model/transactionStatus.dart';

/// Get user's transaction status
TransactionStatus getTransactionStatusData({
  /// specify this variable
  required double transactionId,
}){

  /// string to be returned..
  String transactionStatusString = '';
  Color? fontColor;
  Color? boxColor;

  TransactionStatus? transactionStatusData;


  ///* futureImplement: transaction status should be retrieved from server with
  /// rest api..
  /// For simplicity and to avoid large data size cost, It's better to
  /// represent the transaction status as :
  /// 0 => isPending,
  /// 1 => isComplete,
  /// 2 => isCancelled..
  ///
  /// It's not necessary right now to represent transaction status in the format
  /// below..
  /// transactionStatusData = {
  ///   TransactionStatus.isPending = false,
  ///   TransactionStatus.isComplete = false,
  ///   TransactionStatus.isCancelled = True
  /// }

  double transactionStatus = transactions[transactionId]['status'];

  if (transactionStatus == 0){
    transactionStatusData = TransactionStatus(
        id: transactionId,
        status: 'PENDING',
        fontColor: Color(0xFFA4750A), // Color(0xFF1D90A7),
        boxColor: Color(0xFFFFF4DB), // Color(0xFFDBF9FF)
    );
  }

  else if (transactionStatus == 1){
    transactionStatusData = TransactionStatus(
        id: transactionId,
        status: 'COMPLETE',
        fontColor: Color(0xFF1D90A7), // Color(0xFFA4750A),
        boxColor: Color(0xFFDBF9FF), // Color(0xFFFFF4DB)
    );
  }
  else if (transactionStatus == 2){
    transactionStatusData = TransactionStatus(
        id: transactionId,
        status: 'CANCELLED',
        fontColor: Color(0xFFE63B3B),
        boxColor: Color(0xFFFFDBDB)
    );
  }


  return transactionStatusData!;

  // ///* futureIntegrate: integrate when transaction status is retrievable from
  // /// database..
  // if (TransactionStatus.isPending = true){
  //   returnString = 'PENDING';
  //   fontColor = Color(0xFF1D90A7);
  //   boxColor = Color(0xFFDBF9FF);
  // }
  // else if (TransactionStatus.isComplete = true){
  //   returnString = 'COMPLETE';
  //   fontColor = Color(0xFFA4750A);
  //   boxColor = Color(0xFFFFF4DB);
  // }
  // else if (TransactionStatus.isCancelled = true){
  //   returnString = 'CANCELLED';
  //   fontColor = Color(0xFFE63B3B);
  //   boxColor = Color(0xFFFFDBDB);
  // }
  // else if (TransactionStatus.isPending == false
  //     && TransactionStatus.isComplete == false
  //     && TransactionStatus.isCancelled = false
  // ){
  //   throw Exception('Error Getting Transaction Status');
  // }
}