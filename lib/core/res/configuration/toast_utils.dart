import 'package:flutter/material.dart';

import 'package:fluttertoast/fluttertoast.dart';

enum MessageErrorType { success, error }

void showToast(String msg, MessageErrorType errorType) {
  Fluttertoast.showToast(
    msg: msg,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.TOP,
    backgroundColor: errorType == MessageErrorType.error ? Colors.red : Colors.green,
    textColor: Colors.white,
    fontSize: 16.0,
  );

}
