import 'dart:convert';

class Student {

  Student({
    this.fname,
    this.lname,
    this.contact,
    this.studentNo,
    this.section,
    this.adviser,
    this.email,
    this.password,
    this.pwd,
  });

  String fname;
  String lname;
  int contact;
  String studentNo;
  String section;
  String adviser;
  String email;
  String password;
  bool pwd;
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
    this.adviser,
    this.email,
    this.password,
    this.pwd,
  });

  String id;
  String fname;
  String lname;
  int contact;
  String studentNo;
  String section;
  String adviser;
  String email;
  String password;
  bool pwd;

  factory StudentFetch.fromJson(Map<String, dynamic> json) => StudentFetch(
    id: json["_id"],
    fname: json["fname"],
    lname: json["lname"],
    contact: json["contact"],
    studentNo: json["studentNo"],
    section: json["section"],
    adviser: json["adviser"],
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
    "section": section,
    "adviser": adviser,
    "email": email,
    "password": password,
    "pwd": pwd,
  };
}

