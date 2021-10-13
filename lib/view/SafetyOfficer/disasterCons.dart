import 'dart:convert';


List<Disaster> userFromJson(String str) => List<Disaster>.from(json.decode(str).map((x) => Disaster.fromJson(x))).reversed.toList();
String usersToJson(List<Disaster> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Disaster{

  bool disaster;
  String type;
  int id;
  Disaster({
   this.disaster,this.id,this.type
});
  factory Disaster.fromJson(Map<String, dynamic> json) {
    return Disaster(
      disaster: json['enabled'],
      id: json['id'],
      type: json['type']
    );
  }
  Map<String,dynamic> toJson() =>{
    "enabled": disaster,
    "id": id,
    "type": type,
  };
}