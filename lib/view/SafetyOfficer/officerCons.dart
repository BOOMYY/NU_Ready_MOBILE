import 'dart:convert';

class Officer{
  String employeeID;
  String fname;
  String lname;
  String status;
  String email;
  String password;
  int contact;
  String img;
  String college;
  Officer({this.employeeID,this.fname,this.lname,this.email,this.password,this.status,this.contact,this.img,this.college});
}

List<OfficerFetch> officerFromJson(String str) => List<OfficerFetch>.from(json.decode(str).map((x) => OfficerFetch.fromJson(x)));

String officerToJson(List<OfficerFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
class OfficerFetch{
  String id;
  String employeeID;
  String fname;
  String lname;
  String status;
  String email;
  String password;
  int contact;
  String img;
  String college;

  OfficerFetch({this.id,this.employeeID,this.fname,this.lname,this.email,this.password,this.status,this.contact,this.img,this.college});

  factory OfficerFetch.fromJson(Map<String, dynamic> json) => OfficerFetch(
      id: json["_id"],
      employeeID: json["employeeID"],
      fname: json["fname"],
      lname: json["lname"],
      email: json["email"],
      password: json["password"],
      contact: json["contact"],
      img: json["img"],
      college: json["college"]
  );
  Map<String, dynamic > toJson() =>{
    "_id":id,
    "employeeID": employeeID,
    "fname": fname,
    "lname": lname,
    "email": email,
    "password": password,
    "contact":contact,
    "img":img,
    "college":college
  };
}