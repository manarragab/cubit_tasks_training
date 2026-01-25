import 'package:flutter_app/features/users/domain/entities/name.dart';

class NameModel {
  String? firstname;
  String? lastname;

  NameModel({this.firstname, this.lastname});

  NameModel.fromJson(Map<String, dynamic> json) {
    firstname = json["firstname"];
    lastname = json["lastname"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["firstname"] = firstname;
    _data["lastname"] = lastname;
    return _data;
  }

  Name toEntity() {
    return Name(
      firstname: firstname,
      lastname: lastname,
    );
  }
}
