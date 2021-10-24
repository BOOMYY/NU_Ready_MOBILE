import 'dart:convert';

class ProfClass{
  String Instructor_name, Instructor_id, room, section, day, start, end;

  ProfClass({this.Instructor_name, this.Instructor_id, this.room, this.section, this.day, this.start, this.end});
}

List<ProfClassFetch> profClassFromJson(String str) => List<ProfClassFetch>.from(json.decode(str).map((x) => ProfClassFetch.fromJson(x)));

String profClassToJson(List<ProfClassFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ProfClassFetch{
  String class_Id, Instructor_name, Instructor_id, room, section, day, start, end;

  ProfClassFetch({this.class_Id, this.Instructor_name, this.Instructor_id, this.room, this.section, this.day, this.start, this.end});

  factory ProfClassFetch.fromJson(Map<String, dynamic> json) => ProfClassFetch(
      class_Id : json["_id"],
      Instructor_name: json["Instructor_name"],
      Instructor_id: json["Instructor_id"],
      room: json["room"],
      section: json["section"],
      day: json["day"],
      start: json["start"],
      end: json["end"]
  );
  Map<String, dynamic > toJson() =>{
    "_id" : class_Id,
    "Instructor_name":Instructor_name,
    "Instructor_id": Instructor_id,
    "room": room,
    "section": section,
    "day": day,
    "start": start,
    "end": end,
  };
}

