
import 'dart:convert';



class SafeOrNotSafe {

  SafeOrNotSafe(

      this.name,
      this.status,
      this.date,
      this.time,
      this.building,
      this.floor,

      );

  String name;
  String status;
  String date;
  String time;
  String building;
  String floor;
}



List<SafeOrNotSafeFetch> safeOrNotSafeFromJson(String str) => List<SafeOrNotSafeFetch>.from(json.decode(str).map((x) => SafeOrNotSafeFetch.fromJson(x)));

String safeOrNotSafeToJson(List<SafeOrNotSafeFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SafeOrNotSafeFetch {

  SafeOrNotSafeFetch({
    this.id,
    this.name,
    this.status,
    this.date,
    this.time,
    this.building,
    this.floor,
  });
  String id;
  String name;
  String status;
  String date;
  String time;
  String building;
  String floor;

  factory SafeOrNotSafeFetch.fromJson(Map<String, dynamic> json) => SafeOrNotSafeFetch(
      id: json["_id"],
      name: json["name"],
      status: json["status"],
      date: json["date"],
      time: json["time"],
      building: json["building"],
      floor: json["floor"],
  );

  Map<String, dynamic> toJson() => {
    "_id":id,
    "name": name,
    "status": status,
    "date": date,
    "time": time,
    "building": building,
    "floor": floor
  };
}

