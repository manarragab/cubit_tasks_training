import 'package:flutter/material.dart';
import 'package:flutter_app/features/recipes/domain/entities/recipess.dart';

class CustomNavigator {
 
  static void push(BuildContext context, String routeName, {Object? arguments}) {
    Navigator.pushNamed(
      context,
      routeName,
      arguments: arguments,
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
