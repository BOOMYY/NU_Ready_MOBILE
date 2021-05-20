import 'dart:convert';


class Announcement{
  String subject,type,severity,message;
  Announcement(this.subject,this.type,this.severity,this.message);

}

List<AnnouncementFetch> usersFromJson(String str) => List<AnnouncementFetch>.from(json.decode(str).map((x) => AnnouncementFetch.fromJson(x)));

String usersToJson(List<AnnouncementFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));


class AnnouncementFetch{
  String subject,type,severity,message;

  AnnouncementFetch({this.subject,this.type,this.severity,this.message});

  factory AnnouncementFetch.fromJson(Map<String, dynamic> json) => AnnouncementFetch(
      subject: json['subject'],
      type: json['typeOfAnnouncement'],
      severity: json['severity'],
      message: json['message'],
    );

  Map<String,dynamic> toJson() =>{
    "subject": subject,
    "typeOfAnnouncement": type,
    "severity": severity,
    "message": message,
  };
}