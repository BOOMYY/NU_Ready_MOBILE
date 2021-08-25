import 'dart:convert';

class Responders{
  String employeeID;
  String fname;
  String lname;
  String status;
  String email;
  String password;
  int contact;
  String img;
  String college;
  Responders({this.employeeID,this.fname,this.lname,this.email,this.password,this.status,this.contact,this.img,this.college});
}

List<RespondersFetch> respondersFromJson(String str) => List<RespondersFetch>.from(json.decode(str).map((x) => RespondersFetch.fromJson(x)));

String officerToJson(List<RespondersFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
class RespondersFetch{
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

  RespondersFetch({this.id,this.employeeID,this.fname,this.lname,this.email,this.password,this.status,this.contact,this.img,this.college});

  factory RespondersFetch.fromJson(Map<String, dynamic> json) => RespondersFetch(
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