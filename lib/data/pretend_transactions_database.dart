/// PRETEND TRANSACTIONS DATABASE

///* get transaction

Map transactions = {

  ///* future implement: optimize format to:
  /// id: {
  ///   recipientsName: '...',
  ///   date: ...,
  ///   status: 0, 1, 2  // 0 = pending, 1 = complete, 2 = cancelled
  ///   amount: ...

  0: {
    'recipientsName': 'Mike Anderson',
    'recipientsAccountNumber': 01201000000,
    'date': '01/06/22',
    'status': 1.toDouble(),
    'amount': 52.00
  },

  1: {
    'recipientsName': 'URCS',
    'recipientsAccountNumber': 01201000001,
    'date': '01/06/22',
    'status': 0.toDouble(),
    'amount': 120.00
  },

  2: {
    'recipientsName': 'Wilson Doe',
    'recipientsAccountNumber': 01201000010,
    'date': '01/06/22',
    'status': 1.toDouble(),
    'amount': 52.00
  },

  3: {
    'recipientsName': 'WFP Zimbabwe',
    'recipientsAccountNumber': 01201000100,
    'date': '01/06/22',
    'status': 2.toDouble(),
    'amount': 52.00
  },

  4: {
    'recipientsName': 'Mike Anderson',
    'recipientsAccountNumber': 01201000000,
    'date': '01/06/22',
    'status': 1.toDouble(),
    'amount': 52.00
  },

};