import 'dart:convert';

class Student {

  Student(
    this.fname,
    this.lname,
    this.contact,
    this.studentNo,
    this.college,
    this.email,
    this.password,
    this.pwd,
  );

  String fname;
  String lname;
  int contact;
  String studentNo;
  String college;
  String email;
  String password;
  String pwd;
}



List<StudentFetch> studentFromJson(String str) => List<StudentFetch>.from(json.decode(str).map((x) => StudentFetch.fromJson(x)));

String studentToJson(List<StudentFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class StudentFetch {

  StudentFetch({
    this.id,
    this.fname,
    this.lname,
    this.contact,
    this.studentNo,
    this.college,
    this.email,
    this.password,
    this.pwd,
  });
  bool selected = false;
  String valueA;
  String valueB;
  String id;
  String fname;
  String lname;
  int contact;
  String studentNo;
  String college;
  String email;
  String password;
  String pwd;

  factory StudentFetch.fromJson(Map<String, dynamic> json) => StudentFetch(
    id: json["_id"],
    fname: json["fname"],
    lname: json["lname"],
    contact: json["contact"],
    studentNo: json["studentNo"],
    college: json["section"],
    email: json["email"],
    password: json["password"],
    pwd: json["pwd"],
  );

  Map<String, dynamic> toJson() => {
    "_id":id,
    "fname": fname,
    "lname": lname,
    "contact": contact,
    "studentNo": studentNo,
    "section": college,
    "email": email,
    "password": password,
    "pwd": pwd,
  };
}

