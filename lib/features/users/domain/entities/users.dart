import 'package:flutter_app/features/users/domain/entities/address.dart';
import 'package:flutter_app/features/users/domain/entities/name.dart';

class Users {
  Address? address;
  int? id;
  String? email;
  String? username;
  String? password;
  Name? name;
  String? phone;
  int? v;

  Users({this.address, this.id, this.email, this.username, this.password, this.name, this.phone, this.v});


  @override
  List<Object?> get props => [
    address ?? "",
    id ?? "",
    email ?? "",
    username ?? "",
    password ?? "",
    name ?? "",
    phone ?? "",
    v ?? "",
  ];

  

}
