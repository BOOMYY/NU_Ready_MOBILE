import 'dart:convert';


class SafeOrUnsafe{
  String id,name,status,date,time,building,floor;
  SafeOrUnsafe(this.id,this.name,this.status,this.date,this.time,building,floor);

}

List<SafeOrUnsafeFetch> usersFromJsons(String str) => List<SafeOrUnsafeFetch>.from(json.decode(str).map((x) => SafeOrUnsafeFetch.fromJson(x))).reversed.toList();
String usersToJson(List<SafeOrUnsafeFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));


class SafeOrUnsafeFetch{
  String id,name,status,date,time,building,floor;
  SafeOrUnsafeFetch({this.id,this.name,this.status,this.date,this.time,this.building,this.floor});

  factory SafeOrUnsafeFetch.fromJson(Map<String, dynamic> json) => SafeOrUnsafeFetch(
    id: json['_id'],
    name: json['name'],
    status: json['status'],
    date: json['date'],
    time: json['time'],
    building: json['building'],
    floor: json['floor'],

  );

  Map<String,dynamic> toJson() =>{
    "_id":id,
    "name": name,
    "status": status,
    "date": date,
    "time": time,
    "building":building,
    "floor": floor,
  };
}