import 'dart:convert';

class Faculty{
  String employeeID;
  String fname;
  String lname;
  String college;
  String email;
  String password;
  String status;
  int contact;
  String img;
  String pwd;
  Faculty({this.fname,this.employeeID,this.college,this.lname,this.email,this.password,this.contact,this.img,this.pwd});
}

List<FacultyFetch> facultyFromJson(String str) => List<FacultyFetch>.from(json.decode(str).map((x) => FacultyFetch.fromJson(x)));

String facultyToJson(List<FacultyFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
class FacultyFetch{
  String id;
  String employeeID;
  String fname;
  String lname;
  String college;
  String email;
  String password;
  String status;
  int contact;
  String img;
  String pwd;

  FacultyFetch({this.id,this.employeeID,this.fname,this.lname,this.college,this.email,this.password,this.status,this.contact,this.img,this.pwd});

  factory FacultyFetch.fromJson(Map<String, dynamic> json) => FacultyFetch(
    id: json["_id"],
      employeeID: json["employeeID"],
    fname: json["fname"],
    lname: json["lname"],
    college: json['college'],
    email: json["email"],
    password: json["password"],
    status: json["status"],
    contact: json["contact"],
    img: json["img"],
    pwd: json["pwd"]
  );
  Map<String, dynamic > toJson() =>{
    "_id":id,
    "fname": fname,
    "lname": lname,
    "employeeID": employeeID,
    "college": college,
    "email": email,
    "password": password,
    "status": status,
    "contact":contact,
    "img":img,
    "pwd":pwd
  };
}