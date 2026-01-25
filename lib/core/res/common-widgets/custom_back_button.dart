
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_app/core/res/configuration/color.dart';
import 'package:flutter_svg/svg.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Container(
              height: 50,
              width: 50,
              padding: EdgeInsets.all(12),
              margin: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                  shape: BoxShape.circle, color: CustomColors.backButton),
              child: SvgPicture.asset("assets/svg/back.svg"))),
    );
  }
}
