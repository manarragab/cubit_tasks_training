
import 'package:flutter_app/features/users/data/models/geolocation.dart';
import 'package:flutter_app/features/users/domain/entities/address.dart';

class AddressModel {
  GeolocationModel? geolocation;
  String? city;
  String? street;
  int? number;
  String? zipcode;

  AddressModel({this.geolocation, this.city, this.street, this.number, this.zipcode});

  AddressModel.fromJson(Map<String, dynamic> json) {
    geolocation = json["geolocation"] == null ? null : GeolocationModel.fromJson(json["geolocation"]);
    city = json["city"];
    street = json["street"];
    number = json["number"];
    zipcode = json["zipcode"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(geolocation != null) {
      _data["geolocation"] = geolocation?.toJson();
    }
    _data["city"] = city;
    _data["street"] = street;
    _data["number"] = number;
    _data["zipcode"] = zipcode;
    return _data;
  }
  
  Address toEntity() {
    return Address(
      geolocation: geolocation?.toEntity(),
      city: city,
      street: street,
      number: number,
      zipcode: zipcode,
    );
  }
}

