import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_app/core/res/configuration/context.dart';
import 'package:flutter_app/core/res/configuration/fonts.dart';
import 'package:flutter_app/core/res/configuration/image/custom_image.dart';
import 'package:flutter_app/core/res/configuration/text_field/formatter.dart';
import 'package:flutter_app/core/res/loading/loading_overlay_widget.dart';
import 'package:flutter_svg/svg.dart';

import '../validator.dart';

//enum FelidType { phone, email, none }

class CustomTextField {
 static Widget selectDropDown(
  String Function(dynamic value) onChange, {
  String hint = '',
  String? label,
  FormFieldValidator<dynamic>? validator,
  TextEditingController? controller,
  bool? enabled,
  List<dynamic> allData = const [],
  required String Function(dynamic) getValue,
}) {
  dynamic selectedValue;

  if (controller != null && controller.text.isNotEmpty) {
    selectedValue = allData.firstWhere(
      (e) => getValue(e) == controller.text,
    //orElse: () => null as Gender,
    );
  }

  return DropdownButtonFormField<dynamic>(
   
    value: selectedValue,
    decoration: _defaultDecoration(
      hintText: hint,
       removeHintWrite: true,
    ),
    isExpanded: true,
    validator: validator ??((value) => TValidator.normalValidator(value, hint: hint)),
    items: allData.map((dynamic value) {
      return DropdownMenuItem<dynamic>(
        value: value,
        child: Text(getValue(value)),
      );
    }).toList(),
    onChanged: (newValue) {
      if (controller != null) {
        controller.text = getValue(newValue);
      }
      onChange(newValue);

     },
  );
}


// static Widget selectDropDown({
//   required String hint,
//   String? label,
//   required List<dynamic> allData,
//   required String Function(dynamic) getValue,
//   required void Function(dynamic) onChanged,
//   TextEditingController? controller,
//   bool enabled = true,
// FormFieldValidator<dynamic>? validator,
// }) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//     child: DropdownButtonFormField<dynamic>(
//       isExpanded: true,
//       decoration: InputDecoration(
//         labelText: label,
//         hintText: hint,
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//       ),
//       validator: validator ??((value) => TValidator.normalValidator(value?.trim(), hint: hint)),
//   //    
//       value: allData.firstWhere(
//         (e) => controller?.text == getValue(e),
//         orElse:()=>null as Gender,
//       ),
//       onChanged: enabled
//           ? (value) {
//               if (controller != null) {
//                 controller.text = getValue(value);
//               }
//               onChanged(value);
//               Get.back(); // If you're using a bottom sheet, closes it
//             }
//           : null,
//       items: allData.map<DropdownMenuItem<dynamic>>((value) {
//         return DropdownMenuItem<dynamic>(
//           value: value,
//           child: Text(getValue(value)),
//         );
//       }).toList(),
//     ),
//   );
// }




  static Widget dynamicTextField(
    Function(String value) onChange, {
    String hint = '',
    Widget? suffixIcon,
     Function()? onTapped,
    TextEditingController? controller,

  }) {
    return TextFormField(
      controller: controller,
      onTap: onTapped,

      keyboardType: TextInputType.multiline,
      validator: (value) => TValidator.normalValidator(value?.trim()),
      onChanged: (x) => onChange(replaceArabicNumber(x.trim())),
      decoration: _defaultDecoration(
        removeHintWrite: true,
        prefixIcon: suffixIcon,
        hintText: hint,
      ),
    );
  }

  static Widget numberTextField(
  
    Function(String value) onChange, {
    TextEditingController? controller,
    String hint = '',
    Widget? prefixIcon,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
       TextFormField(
        controller: controller,
        
              keyboardType: TextInputType.number,
              inputFormatters: [CustomFormatter.onlyDouble()],
              validator: (value) => TValidator.normalValidator(value?.trim()),
              onChanged: (x) => onChange(replaceArabicNumber(x.trim())),
              decoration: _defaultDecoration(
               // prefixIcon: const SizedBox(),
                hintText: hint,
              ),
            ),
      ],
    );
  }

  static Widget phoneTextField(
    Function(String value) onChange, {
    String? hint,
    Widget? prefixIcon,
    TextEditingController? controller,
    bool readOnly = false,
  }) {
    return addTitle(
      title: "Phone",
      child: TextFormField(
        readOnly: readOnly,
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(signed: true),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        validator: (value) => TValidator.normalValidator(value?.trim()),
        onChanged: (x) => onChange(x),
        decoration: _defaultDecoration(
            prefixIcon: prefixIcon ?? const Icon(Icons.phone_android),
            hintText: hint ?? "Phone",
            removeHintWrite: true),
      ),
    );
  }

  static _defaultDecoration({
    Widget? prefixIcon,
    Widget? suffixIcon,
    String? hintText = "",
    bool removeHintWrite = false,
  }) {
    double radius = 20;
    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: BorderSide(
            color: const Color.fromARGB(255, 101, 101, 101), width: 2, style: BorderStyle.solid),
      ),
      suffixIconConstraints: const BoxConstraints(
        maxHeight: 35,
      ),
      suffixIcon: suffixIcon,
      counter: const Offstage(),
      // prefixIcon: prefixIcon,
      hintText: "${removeHintWrite ? '' :  "write"} $hintText",
      hintStyle: TFonts.inter(
          color: Colors.grey,
          fontSize: 16,
          fontWeight: TFontWights.regular),
      labelStyle: TFonts.inter(
          color: Colors.grey,
          fontSize: 16,
          fontWeight: TFontWights.bold),
      errorStyle: TFonts.inter(
        color: Colors.red,
        fontSize: 16,
        fontWeight: TFontWights.bold,
      ),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: Color.fromARGB(255, 127, 127, 127))),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: Color.fromARGB(255, 188, 189, 190))),
      focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: Colors.grey)),
      fillColor:  const Color.fromARGB(255, 251, 251, 251),
      hoverColor: Colors.grey,
      focusColor: Colors.grey,
      iconColor: Colors.grey,
      filled: true,
    );
  }

  static Widget passwordTextField(
    Function(String value) onChange, {
    String? hint,
    required bool isVisible,
    required Function() changeVisible,
    String? Function(String?)? validator,
    TextEditingController? controller,
    List<String>? autoFillHints,
    TextInputAction? textInputAction,
  }) {
    return addTitle(
      title: 'Password',
      child: TextFormField(
        textInputAction: textInputAction,
        controller: controller,
        onEditingComplete: () => TextInput.finishAutofillContext(),
        autofillHints: autoFillHints,
        onChanged: (x) => onChange(x.trim()),
        obscureText: isVisible,
        validator: validator ?? (x) => TValidator.normalValidator(x?.trim()),
        decoration: _defaultDecoration(
          suffixIcon: Padding(
            padding: const EdgeInsetsDirectional.only(end: 15.0),
            child: InkWell(
                onTap: changeVisible,
                child: Text(
                    !isVisible ? "hide" : "show",)),
          ),
          hintText: hint ?? "Password",
          removeHintWrite: true,
        ),
      ),
    );
  }

  static Widget nameTextField(
    Function(String value) onChange, {
    String? hint,
    String? Function(String?)? validator,
    TextEditingController? controller,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.name,
      onChanged: (x) => onChange(x.trim()),
      validator:
          validator ?? ((value) => TValidator.normalValidator(value?.trim())),
      decoration: _defaultDecoration(
        hintText: hint ?? "Name",
        removeHintWrite: true,
      ),
    );
  }

  static Widget paragraphTextField(
    Function(String value) onChange, {
    String hint = '',
    bool isRequired = false,
    TextEditingController? controller,
    // String? Function(String?)? validator,
  }) {
    return TextFormField(
      keyboardType: TextInputType.name,
      controller: controller,
      validator: isRequired
          ? (value) => TValidator.normalValidator(value?.trim())
          : null,
      onChanged: (x) => onChange(x.trim()),
      maxLines: null,
      minLines: 6,
      decoration: _defaultDecoration(
        hintText: hint,
        removeHintWrite: true,
      ),
    );
  }

  static Widget websiteTextField(
    Function(String value) onChange, {
    String hint = '',
    // String? chosenText,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        child: TextFormField(
          // controller: TextEditingController(text: chosenText),
          validator: (x) => TValidator.website(x?.trim().toLowerCase()),
          onChanged: (x) => onChange(x.trim()),
          keyboardType: TextInputType.name,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 12),
            prefixIcon: Padding(
              padding: EdgeInsetsDirectional.only(
                  start: 16, top: 12, bottom: 12, end: 16),
              child: SvgPicture.asset(
                "icoPersonalWebsite",
                height: 17.61,
                width: 14,
                fit: BoxFit.fill,
                color: Colors.grey,
              ),
            ),
            hintText: "www.example.com",
            hintStyle: TFonts.inter(
              color: Colors.grey,
              fontSize: TFontSizes.f14,
              fontWeight: TFontWights.regular,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(3),
              borderSide: BorderSide(
                  color: Colors.grey,
                  width: 2,
                  style: BorderStyle.solid),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(3),
              borderSide: BorderSide(
                  color: Colors.grey,
                  width: 2,
                  style: BorderStyle.solid),
            ),
            fillColor: const Color.fromARGB(255, 243, 243, 243),
            filled: true,
          ),
        ),
      ),
    );
  }

  static Widget dropDownTextField({
    String hint = '',
    Widget? prefixIcon,
    required Function() onDropDownPress,
    String? chosenText,
    bool isRequired = false,
    bool faelid = false,
    TextEditingController? controller,
      Widget? suffixIcon,
  }) {
    return InkWell(
      onTap: onDropDownPress,
      child: Stack(
        alignment: AlignmentDirectional.centerEnd,
        children: [
          IgnorePointer(
            ignoring: true,
            child: SizedBox(
              //height: 50,
              child: TextFormField(
                enabled: true,
                style: TFonts.inter(
                    color: Colors.grey,
                    fontSize: 14,
                    fontWeight: TFontWights.bold),
                controller:
                    controller ?? TextEditingController(text: chosenText),
                validator: isRequired
                    ? (value) => TValidator.normalValidator(value)
                    : null,
                decoration: _defaultDecoration(
                  removeHintWrite: true,
                  prefixIcon: prefixIcon,
                  suffixIcon:
                     Padding(
                       padding: const EdgeInsets.all(18),
                       child: SvgPicture.asset("assets/svg/select.svg" ,  ),
                     ),


                  hintText: hint,
                ),
              ),
            ),
          ),
          PositionedDirectional(
            top: 5,
            child: chosenText?.isEmpty ?? true
                ? InkWell(
                    onTap: onDropDownPress,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 15),
                      child: SizedBox(
                        // height: 50,
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: SvgPicture.asset(
                            "assets/svg/down.svg",
                            height: 6,
                          ),
                        ),
                      ),
                    ),
                  )
                : Container(),
          )
        ],
      ),
    );
  }

  static Widget datePickerTextField({
    String? hint,
    required String prefixIconPath,
    required Function() onDatePickerPress,
    TextEditingController? controller,
    bool isRequired = false,
  }) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onDatePickerPress,
      child: Stack(
        alignment: AlignmentDirectional.centerEnd,
        children: [
          IgnorePointer(
            ignoring: true,
            child: SizedBox(
              child: TextFormField(
                enabled: true,
                controller: controller,
                validator: (value) {
                  if (isRequired) {
                    return TValidator.normalValidator(value);
                  } else {
                    return null;
                  }
                },
                decoration: _defaultDecoration(
                  removeHintWrite: true,
                  hintText: hint ?? "Date",
                ),
              ),
            ),
          ),
          PositionedDirectional(
            top: 5,
            child: InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: onDatePickerPress,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(
                    end: 12, top: 10, bottom: 10),
                child: SizedBox(
                  child: SvgPicture.asset(
                    prefixIconPath,
                    height: 25,
                    width: 25,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  static Widget emailTextField(
    Function(String value) onChange, {
    TextEditingController? controller,
    List<String>? autoFillHints,
    bool readOnly = false,
  }) {
    return TextFormField(
      readOnly: readOnly,
      controller: controller,
      textInputAction: TextInputAction.next,
      autofillHints: autoFillHints,
      keyboardType: TextInputType.emailAddress,
      onChanged: (x) => onChange(x.trim()),
      validator: ((value) => TValidator.email(value?.trim())),
      decoration: _defaultDecoration(
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SvgPicture.asset(
            "assets/svg/icons.svg",
            color: Colors.grey,
          ),
        ),
        removeHintWrite: true,
        hintText: "Email",
      ),
    );
  }

  static Widget addTitle(
      {String title = "",
      bool showTitle = true,
      required TextFormField child}) {
    return child;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            if (showTitle)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Text(
                  title,
                  style: TFonts.textTitleStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            if (showTitle)
              const SizedBox(
                height: 10,
              ),
          ],
        ),
        child,
      ],
    );
  }

  static Widget searchAppBarField() {
    return Padding(
      padding: EdgeInsetsDirectional.only(
        bottom: 16,
        start: 16,
        end: 16,
        top: 140,
      ),
      child: TextField(
        decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 17, vertical: 9),
            fillColor: Colors.white,
            hintText: "عن أي شيء تبحث؟",
            hintStyle: TFonts.inter(
              fontSize: TFontSizes.f12,
              fontWeight: TFontWights.regular,
              color: Colors.grey,
            ),
            suffixIcon: ClipRRect(
              borderRadius: BorderRadius.circular(35),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0),
                child: Icon(Icons.search),
              ),
            ),
            filled: true,
            border: const OutlineInputBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(35),
              ),
              borderSide: BorderSide(
                color: Colors.transparent,
              ),
            ),
            enabledBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(35),
              ),
              borderSide: BorderSide(
                color: Colors.transparent,
              ),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(35),
              ),
              borderSide: BorderSide(
                color: Colors.transparent,
              ),
            )),
      ),
    );
  }

  static Widget searchField(
    Function(String value) onChange, {
    String hint = "",
    TextEditingController? controller,
    List<String>? autoFillHints,
    void Function()? searchTap,
    EdgeInsetsGeometry? padding,
     required Function() OnTap, 
  }) {
    return Padding(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        // height: 50,
        child: TextFormField(
         // readOnly: true,
          controller: controller,
          autofillHints: autoFillHints,
          keyboardType: TextInputType.text,
          onTap: OnTap,
        //  keyboardType: const TextInputType.numberWithOptions(signed: true),
          style: TFonts.inter(
              color:Colors.grey,
              fontSize: 18,
              fontWeight: TFontWights.bold),
          onChanged: (x) => onChange(x.trim()),
          decoration: _defaultDecoration(
            suffixIcon: InkWell(
              onTap: searchTap,
              child:  Container(
                margin: const EdgeInsets.only(right: 10),
                child: SvgPicture.asset("assets/svg/search.svg"),
              ),
            ),
            removeHintWrite: true,
            hintText: hint,
          ),
        ),
      ),
    );
  }

  // static chat(
  //   Function(String value) onChange, {
  //   String hint = "",
  //   TextEditingController? controller,
  //   List<String>? autoFillHints,
  //   void Function()? onTap,
  //   EdgeInsetsGeometry? padding,
  // }) {
  //   final button = Directionality(
  //       textDirection: TextDirection.ltr,
  //       child: SizedBox(
  //         width: 50,
  //         height: 50,
  //         child: LoadingOverLay(
  //           id: loadingIconID,
  //           showLoadingOnly: true,
  //           child: GestureDetector(
  //               onTap: onTap, child: SvgPicture.asset("assets/svg/send.svg")),
  //         ),
  //       ));
  //   return Padding(
  //     padding: padding ?? EdgeInsets.symmetric(horizontal: 16.w, vertical: 10),
  //     child: SizedBox(
  //       child: Row(
  //         children: [
  //           Expanded(
  //             child: TextFormField(
  //               controller: controller,
  //               autofillHints: autoFillHints,
  //               style: TFonts.inter(
  //                   color: CustomColors.primary,
  //                   fontSize: 14.sp,
  //                   fontWeight: TFontWights.bold),
  //               onChanged: (x) => onChange(x.trim()),
  //               decoration: InputDecoration(
  //                 filled: true,
  //                 hintText: CustomTrans.message.tr,
  //                 hintStyle: TFonts.cardBody(color: Colors.grey),
  //                 fillColor: const Color(0xffF2F2F2),
  //                 border: OutlineInputBorder(
  //                   borderSide: const BorderSide(
  //                     color: Colors.transparent,
  //                   ),
  //                   borderRadius: BorderRadius.circular(10),
  //                 ),
  //                 enabledBorder: OutlineInputBorder(
  //                   borderSide: const BorderSide(
  //                     color: Colors.transparent,
  //                   ),
  //                   borderRadius: BorderRadius.circular(10),
  //                 ),
  //               ),
  //             ),
  //           ),
  //           const SizedBox(
  //             width: 10,
  //           ),
  //           button,
  //         ],
  //       ),
  //     ),
  //   );
  // }


  static Widget chat(
  Function(String value) onChange, {
  String hint = "",
  TextEditingController? controller,
  List<String>? autoFillHints,
  void Function()? onTap,
  void Function()? tapCamera,
  EdgeInsetsGeometry? padding,
  File? image, // ✅ جديد: الصورة اللي هتظهر
}) {
  final button = Directionality(
        textDirection: TextDirection.ltr,
        child: SizedBox(
          width: 50,
          height: 40,
          child: LoadingOverLay(
            id: loadingIconID,
            showLoadingOnly: true,
            child: GestureDetector(
                onTap: onTap, child: SvgPicture.asset("assets/svg/send.svg")),
          ),
        ));
  return Padding(
  padding: padding ?? EdgeInsets.symmetric(horizontal: 16, vertical: 10),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (image != null) // ✅ عرض الصورة المختارة
        Container(
          margin: const EdgeInsets.only(bottom: 10),
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.file(
              image,
              fit: BoxFit.cover,
            ),
          ),
        ),
      SizedBox(
        child: Row(
          children: [
            Expanded(
              child: TextFormField(
                
                controller: controller,
                autofillHints: autoFillHints,
                style: TFonts.inter(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: TFontWights.bold,
                ),
                onChanged: (x) => onChange(x.trim()),
                decoration: InputDecoration(
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(12),
                    child: GestureDetector(
                      onTap: tapCamera,
                      child: CustomImage.asset(
                        "assets/svg/camera.svg",
                        height: 15,
                        width: 15,
                        color: const Color.fromARGB(255, 10, 68, 116),
                      ),
                    ),
                  ),
                  filled: true,
                  hintText: "message",
                  hintStyle: TFonts.cardBody(color: Colors.grey),
                  fillColor: const Color(0xffF2F2F2),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.transparent),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.transparent),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
          button
          ],
        ),
      ),
    ],
  ),
);


}

}

String replaceArabicNumber(String input) {
  const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
  const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

  for (int i = 0; i < english.length; i++) {
    input = input.replaceAll(arabic[i], english[i]);
  }
  //Print.info(input);
  return input;
}
