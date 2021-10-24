import 'dart:convert';

class Conversation{
  String conversationID;
  var members = [];

  Conversation({this.conversationID, this.members});
}

List<ConversationFetch> conversationFromJson(String str) => List<ConversationFetch>.from(json.decode(str).map((x) => ConversationFetch.fromJson(x)));
String conversationToJson(List<ConversationFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));


class ConversationFetch{
  String conversationID;
  var members = [];


  ConversationFetch({this.conversationID, this.members});

  factory ConversationFetch.fromJson(Map<String, dynamic> json) => ConversationFetch(
      conversationID: json["_id"],
        members: json["members"]
  );

  Map<String, dynamic > toJson() =>{
    "_id":conversationID,
    "members":members
  };
}
