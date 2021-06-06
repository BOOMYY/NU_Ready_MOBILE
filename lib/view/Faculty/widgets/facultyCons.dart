import 'dart:convert';

class Faculty{
  String id;
  String fname;
  String lname;
  String employeeID;
  String college;
  String email;
  String password;

  Faculty({this.id,this.fname,this.employeeID,this.college,this.lname,this.email,this.password});
}

List<FacultyFetch> facultyFromJson(String str) => List<FacultyFetch>.from(json.decode(str).map((x) => FacultyFetch.fromJson(x)));

String facultyToJson(List<FacultyFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
class FacultyFetch{
  String id;
  String fname;
  String lname;
  String employeeID;
  String college;
  String email;
  String password;

  FacultyFetch({this.id,this.fname,this.employeeID,this.college,this.lname,this.email,this.password});

  factory FacultyFetch.fromJson(Map<String, dynamic> json) => FacultyFetch(
    id: json["_id"],
    fname: json["fname"],
    lname: json["lname"],
    employeeID: json["employeeID"],
    college: json['college'],
    email: json["email"],
    password: json["password"]
  );
  Map<String, dynamic > toJson() =>{
    "_id":id,
    "fname": fname,
    "lname": lname,
    "employeeID": employeeID,
    "college": college,
    "email": email,
    "password": password,
  };
}