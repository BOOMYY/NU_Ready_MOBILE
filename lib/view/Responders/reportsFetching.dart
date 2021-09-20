import 'dart:convert';


class Reports{
  String subject,type,severity,message,date,time;
  Reports(this.subject,this.type,this.severity,this.message,this.date,this.time);

}

List<ReportsFetch> usersFromJson(String str) => List<ReportsFetch>.from(json.decode(str).map((x) => ReportsFetch.fromJson(x))).reversed.toList();
String usersToJson(List<ReportsFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));


class ReportsFetch{
  String id,report,possibleReport,message,ID,name,status,date,time,building,floor;

  ReportsFetch({this.id,this.report,this.possibleReport,this.message,this.ID,this.name,this.status,this.date,this.time,this.building,this.floor});

  factory ReportsFetch.fromJson(Map<String, dynamic> json) => ReportsFetch(
      id: json['_id'],
      report: json['report'],
      possibleReport: json['possibleReport'],
      message: json['message'],
      ID: json['ID'],
      name: json['name'],
      status: json['status'],
      date: json['date'],
      time: json['time'],
      building: json['building'],
      floor: json['floor']
  );

  Map<String,dynamic> toJson() =>{
    "_id":id,
    "report": report,
    "possibleReport": possibleReport,
    "message": message,
    "ID": ID,
    "name": name,
    "status":status,
    "date": date,
    "time": time,
    "building": building,
    "floor": floor
  };
}