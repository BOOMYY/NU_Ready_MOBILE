import 'dart:convert';


class Announcement{
  String subject,type,severity,message,date,time;
  Announcement(this.subject,this.type,this.severity,this.message,this.date,this.time);

}

List<AnnouncementFetch> usersFromJson(String str) => List<AnnouncementFetch>.from(json.decode(str).map((x) => AnnouncementFetch.fromJson(x))).reversed.toList();
String usersToJson(List<AnnouncementFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));


class AnnouncementFetch{
  String subject,type,severity,message,date,time;

  AnnouncementFetch({this.subject,this.type,this.severity,this.message,this.date,this.time});

  factory AnnouncementFetch.fromJson(Map<String, dynamic> json) => AnnouncementFetch(
      subject: json['subject'],
      type: json['typeOfAnnouncement'],
      severity: json['severity'],
      message: json['message'],
      date: json['date'],
      time: json['time']
    );

  Map<String,dynamic> toJson() =>{
    "subject": subject,
    "typeOfAnnouncement": type,
    "severity": severity,
    "message": message,
    "date": date,
    "time": time
  };
}