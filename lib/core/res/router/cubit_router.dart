import 'package:flutter/material.dart';

class CustomNavigator {
  static void push(BuildContext context, String routeName, {Object? args}) {
    Navigator.pushNamed(
      context,
      routeName,
      arguments: args,
    );
  }

  static void pop(BuildContext context) {
    Navigator.pop(context);
  }

  static void pushReplacement(
      BuildContext context, String routeName, {Object? args}) {
    Navigator.pushReplacementNamed(
      context,
      routeName,
      arguments: args,
    );
  }
}
