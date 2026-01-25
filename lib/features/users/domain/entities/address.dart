import 'package:flutter_app/features/users/domain/entities/geolocation.dart';

class Address {
  Geolocation? geolocation;
  String? city;
  String? street;
  int? number;
  String? zipcode;

  Address({this.geolocation, this.city, this.street, this.number, this.zipcode});

  @override
  List<Object> get props => [
    geolocation ?? "",
    city ?? "",
    street ?? "",
    number ?? "",
    zipcode ?? "",
  ];
  
}