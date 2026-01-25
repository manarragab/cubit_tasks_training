import 'package:flutter_app/features/users/domain/entities/geolocation.dart';

class GeolocationModel {
  String? lat;
  String? long;

  GeolocationModel({this.lat, this.long});

  GeolocationModel.fromJson(Map<String, dynamic> json) {
    lat = json["lat"];
    long = json["long"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["lat"] = lat;
    _data["long"] = long;
    return _data;
  }
  Geolocation toEntity() {
    return Geolocation(
      lat: lat,
      long: long,
    );
  }
}