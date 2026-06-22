import 'package:flutter/material.dart';

void displaySnackBar(String msg, BuildContext context) {
  var snackbar = SnackBar(
    content: Text(msg, style: TextStyle(color: Colors.black)),
    duration: Duration(seconds: 3),
    backgroundColor: Colors.greenAccent,
  );
  ScaffoldMessenger.of(context).showSnackBar(snackbar);
}

void displayErrorSnackBar(String msg, BuildContext context) {
  var snackbar = SnackBar(
    content: Text(msg, style: TextStyle(color: Colors.white)),
    duration: Duration(seconds: 3),
    backgroundColor: Colors.red,
  );
  ScaffoldMessenger.of(context).showSnackBar(snackbar);
}
