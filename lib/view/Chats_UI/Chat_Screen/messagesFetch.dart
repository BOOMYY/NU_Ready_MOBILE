import 'dart:convert';

class Messages{
  String messageID, conversationID, senderID,text;


  Messages({this.messageID, this.conversationID,this.senderID,this.text});
}

List<MessagesFetch> messagesFromJson(String str) => List<MessagesFetch>.from(json.decode(str).map((x) => MessagesFetch.fromJson(x)));
String messagesToJson(List<MessagesFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));


class MessagesFetch{
  String messageID, conversationID, senderID,text;

  MessagesFetch({this.messageID, this.conversationID,this.senderID,this.text});

  factory MessagesFetch.fromJson(Map<String, dynamic> json) => MessagesFetch(
      messageID: json["_id"],
      conversationID: json["conversationId"],
      senderID: json["sender"],
      text: json['text']

  );
  Map<String, dynamic > toJson() =>{
    "_id":messageID,
    "conversationId":conversationID,
    "sender":senderID,
    "text":text
  };
}
