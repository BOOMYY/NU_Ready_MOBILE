import 'dart:convert';

class Friend{
  String friendID;
  String fname;
  String lname;
  String email;
  Friend({this.friendID,this.fname,this.lname,this.email});
}

List<FriendFetch> friendFromJson(String str) => List<FriendFetch>.from(json.decode(str).map((x) => FriendFetch.fromJson(x)));

String friendToJson(List<FriendFetch> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
class FriendFetch{
  String friendID;
  String fname;
  String lname;
  String email;
  FriendFetch({this.friendID,this.fname,this.lname,this.email});

  factory FriendFetch.fromJson(Map<String, dynamic> json) => FriendFetch(
      friendID: json["_id"],
      fname: json["fname"],
      lname: json["lname"],
      email: json["email"]
  );
  Map<String, dynamic > toJson() =>{
    "_id":friendID,
    "fname": fname,
    "lname": lname,
    "email": email,
  };
}