
import 'package:flutter_app/features/users/data/models/address_model.dart';
import 'package:flutter_app/features/users/data/models/name_model.dart';
import 'package:flutter_app/features/users/domain/entities/users.dart';

class UsersModel {
  AddressModel? address;
  int? id;
  String? email;
  String? username;
  String? password;
  NameModel? name;
  String? phone;
  int? v;

  UsersModel({this.address, this.id, this.email, this.username, this.password, this.name, this.phone, this.v});

  UsersModel.fromJson(Map<String, dynamic> json) {
    address = json["address"] == null ? null : AddressModel.fromJson(json["address"]);
    id = json["id"];
    email = json["email"];
    username = json["username"];
    password = json["password"];
    name = json["name"] == null ? null : NameModel.fromJson(json["name"]);
    phone = json["phone"];
    v = json["__v"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(address != null) {
      _data["address"] = address?.toJson();
    }
    _data["id"] = id;
    _data["email"] = email;
    _data["username"] = username;
    _data["password"] = password;
    if(name != null) {
      _data["name"] = name?.toJson();
    }
    _data["phone"] = phone;
    _data["__v"] = v;
    return _data;
  }

Users toEntity() {
    return Users(
      address: address?.toEntity(),
      id: id,
      email: email,
      username: username,
      password: password,
      name: name?.toEntity(),
      phone: phone,
      v: v,
    );
  }




}