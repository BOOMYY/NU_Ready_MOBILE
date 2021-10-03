import 'dart:convert';

class FacultyMob{
  String employeeID;
  String email;
  String password;
  FacultyMob({this.employeeID,this.email,this.password});
}

List<FacultyFetchM> facultyFromJson(String str) => List<FacultyFetchM>.from(json.decode(str).map((x) => FacultyFetchM.fromJson(x)));

String facultyToJson(List<FacultyFetchM> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
class FacultyFetchM{
  String employeeID;
  String email;
  String password;
  FacultyFetchM({this.employeeID,this.email,this.password});

  factory FacultyFetchM.fromJson(Map<String, dynamic> json) => FacultyFetchM(
      employeeID: json["employeeID"],
      email: json["email"],
      password: json["password"],
  );
  Map<String, dynamic > toJson() =>{
    "employeeID": employeeID,
    "email": email,
    "password": password,
  };
}