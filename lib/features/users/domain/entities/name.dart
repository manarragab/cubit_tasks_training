class Name {
  String? firstname;
  String? lastname;

  Name({this.firstname, this.lastname});


 @override
  List<Object> get props => [
    firstname ?? "",
    lastname ?? "",
  ];

}