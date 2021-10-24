import 'dart:convert';

class Student {

  Student(
    this.fname,
    this.lname,
    this.contact,
    this.studentNo,
    this.section,
    this.college,
    this.email,
    this.password,
    this.pwd,
      this.img
  );

  String fname;
  String lname;
  int contact;
  String studentNo;
  String section;
  String college;
  String email;
  String password;
  String pwd;
  String img;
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
    this.section,
    this.college,
    this.email,
    this.password,
    this.pwd,
    this.img,
    this.contact1,
    this.guardian1,
    this.contact2,
    this.guardian2
  });
  bool selected = false;
  String valueA;
  String valueB;
  String id;
  String fname;
  String lname;
  int contact;
  String studentNo;
  String section;
  String college;
  String email;
  String password;
  String pwd;
  String img;
  int contact1,contact2;
  String guardian1,guardian2;

  factory StudentFetch.fromJson(Map<String, dynamic> json) => StudentFetch(
    id: json["_id"],
    fname: json["fname"],
    lname: json["lname"],
    contact: json["contact"],
    studentNo: json["studentNo"],
    section: json["section"],
    college: json["college"],
    email: json["email"],
    password: json["password"],
    pwd: json["pwd"],
    img: json["img"],
    contact1: json["contact1"],
    guardian1: json["guardian1"],
    contact2: json["contact2"],
    guardian2: json["guardian2"]
  );

  Map<String, dynamic> toJson() => {
    "_id":id,
    "fname": fname,
    "lname": lname,
    "contact": contact,
    "studentNo": studentNo,
    "section": section,
    "college": college,
    "email": email,
    "password": password,
    "pwd": pwd,
    "img": img,
    "contact1": contact1,
    "guardian1": guardian1,
    "contact2": contact2,
    "guardian2": guardian2
  };
}

