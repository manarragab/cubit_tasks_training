

import 'package:flutter/material.dart';
import 'package:flutter_app/core/res/configuration/app_bar.dart';
import 'package:flutter_app/core/res/configuration/bottom_sheet/date_picker.dart';
import 'package:flutter_app/core/res/configuration/text_field/text_field.dart';

class FilterWidget extends StatelessWidget {
  const FilterWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.appBar(
      "Filter",
      ),
      body: Column(
        children: [
          Row(
            children: [
              Flexible(
                child: CustomTextField.datePickerTextField(
                    prefixIconPath: "",
                    onDatePickerPress: () {
                      CustomDatePicker((date) {
                        print(" date:::::: $date");
                      }).showDatePicker(context);
                    }),
              )
            ],
          ),
        ],
      ),
    );
  }
}
