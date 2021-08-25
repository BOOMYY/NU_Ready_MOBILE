import 'dart:convert';


List<Disaster> usersFromJson(String str) => List<Disaster>.from(json.decode(str).map((x) => Disaster.fromJson(x))).reversed.toList();
String usersToJson(List<Disaster> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Disaster{

  bool disaster;
  int id;
  Disaster({
   this.disaster,this.id
});
  factory Disaster.fromJson(Map<String, dynamic> json) {
    return Disaster(
      disaster: json['enabled'],
      id: json['id'],
    );
  }
  Map<String,dynamic> toJson() =>{
    "enabled": disaster,
    "id": id,

  };
}