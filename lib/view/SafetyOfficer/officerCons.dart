import 'dart:convert';

class Officer{
  String id;
  String fname;
  String lname;
  String employeeID;

  String email;
  String password;

  Officer({this.id,this.fname,this.employeeID,this.lname,this.email,this.password});
}

List<OfficerFetch> officerFromJson(String str) => List<OfficerFetch>.from(json.decode(str).map((x) => OfficerFetch.fromJson(x)));

String officerToJson(List<OfficerFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
class OfficerFetch{
  String id;
  String fname;
  String lname;
  String employeeID;
  String email;
  String password;

  OfficerFetch({this.id,this.fname,this.employeeID,this.lname,this.email,this.password});

  factory OfficerFetch.fromJson(Map<String, dynamic> json) => OfficerFetch(
      id: json["_id"],
      fname: json["fname"],
      lname: json["lname"],
      employeeID: json["employeeID"],
      email: json["email"],
      password: json["password"]
  );
  Map<String, dynamic > toJson() =>{
    "_id":id,
    "fname": fname,
    "lname": lname,
    "employeeID": employeeID,
    "email": email,
    "password": password,
  };
}