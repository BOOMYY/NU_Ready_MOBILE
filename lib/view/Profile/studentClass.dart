import 'dart:convert';

class StudentClass{
  String student_id, class_id;

  StudentClass({this.student_id, this.class_id});
}

//List<StudentClassFetch> studentClassFromJson(String str) => List<StudentClassFetch>.from(json.decode(str).map((x) => StudentClassFetch.fromJson(x)));
//
//String studentClassToJson(List<StudentClassFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

List<StudentClassFetch> classFromJson(String str) => List<StudentClassFetch>.from(json.decode(str).map((x) => StudentClassFetch.fromJson(x)));
String classToJson(List<StudentClassFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));


class StudentClassFetch{
  String student_id, class_id;

  StudentClassFetch({this.student_id, this.class_id});

  factory StudentClassFetch.fromJson(Map<String, dynamic> json) => StudentClassFetch(
    student_id: json["student_id"],
    class_id: json["class_id"]
  );
  Map<String, dynamic > toJson() =>{
    "student_id":student_id,
    "class_id": class_id
  };
}