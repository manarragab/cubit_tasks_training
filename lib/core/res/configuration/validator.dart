
import 'print_types.dart';

class TValidator {
  static dynamic normalValidator(String? value,{String? hint,bool Function(dynamic)? validate}) {
    bool showValidate = false;
    if(validate != null){
      showValidate = validate(value!);
    }
    if (value == null || value.isEmpty) {
      return hint ?? "mustHaveValue";
    }else if(showValidate){
      return hint ?? "mustHaveValue";
    }else{
      return null;
    }
  }

  static String? egyptianNumberValidator(
    String? value, {
    String? hint,
  }) {
   return normalValidator(value,hint: "writePhone",validate: (value){
     return !(value.startsWith("01") && value.length == 11);
    });
  }

  static String? confirmPasswordValidate(
      {required String? value, required String password}) {
    sPrint.info('value:: $value  password:: $password');

    return normalValidator(value,hint: "wrongConfirmedPassword",validate: (value){
      return !(value == password);
    });
   /* if (value == null || value.isEmpty) {
      return CustomTrans.mustHaveValue.tr;
    } else if (!(value == password)) {
      return CustomTrans.wrongConfirmedPassword.tr;
    } else {
      return null;
    }*/
  }

  static String? itemInList({required String? item, required List<String> list}) {
    if (item == null || item.isEmpty) {
      return "mustHaveValue";
    } else if (!(list.any((element) => element == item))) {
      return "wrong choose";
    } else {
      return null;
    }
  }

  static String? email(String? value) {
  return normalValidator(
    value,
    hint: "wrongEmail",
    validate: (value) {
      // simple email regex
      final emailReg = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      return !emailReg.hasMatch(value);
    },
  );
}


  static String? website(String? value) {
  if (value != null && value.isNotEmpty) {
    final urlReg = RegExp(
      r'^(https?:\/\/)?(www\.)?([a-zA-Z0-9\-_]+\.)+[a-zA-Z]{2,}(/.*)?$'
    );

    if (!urlReg.hasMatch(value)) {
      return "wrongWebSite";
    }
  }
  return null;
}

}
