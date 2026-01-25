class Geolocation {
  String? lat;
  String? long;

  Geolocation({this.lat, this.long});

  @override
  List<Object> get props => [
    lat ?? "",
    long ?? "",
  ];
}