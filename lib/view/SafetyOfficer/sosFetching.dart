import 'dart:convert';


class Sos{
  String subject,type,severity,message,date,time;
  Sos(this.subject,this.type,this.severity,this.message,this.date,this.time);

}

List<SosFetch> FromJson(String str) => List<SosFetch>.from(json.decode(str).map((x) => SosFetch.fromJson(x))).reversed.toList();
String usersToJson(List<SosFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));


class SosFetch{
  String id,ID,name,status,date,time,building,floor;
  bool remarks;
  SosFetch({this.id,this.ID,this.name,this.status,this.remarks,this.date,this.time,this.building,this.floor});

  factory SosFetch.fromJson(Map<String, dynamic> json) => SosFetch(
      id: json['_id'],
      ID: json['ID'],
      name: json['name'],
      status: json['status'],
      remarks: json['remarks'],
      date: json['date'],
      time: json['time'],
      building: json['building'],
      floor: json['floor'],
  );

  Map<String,dynamic> toJson() =>{
    "_id":id,
    "ID": ID,
    "name": name,
    "status": status,
    "remarks":remarks,
    "date": date,
    "time": time,
    "building":building,
    "floor": floor,
  };
}