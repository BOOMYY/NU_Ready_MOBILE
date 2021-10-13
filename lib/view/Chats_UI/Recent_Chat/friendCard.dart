import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:nu_ready/view/Chats_UI/Chat_Screen/chat_screen.dart';
import 'package:nu_ready/view/Chats_UI/Recent_Chat/friend.dart';
import 'package:http/http.dart' as http;

class FriendCard extends StatefulWidget {

  final String friendID;
  final String conversationID;
  final String currentUser;
  FriendCard(this.friendID, this.conversationID, this.currentUser);

  @override
  _FriendCardState createState()  {
    return _FriendCardState(friendID,conversationID, currentUser);}
}

class _FriendCardState extends State<FriendCard> {

  String friendID;
  FriendFetch friendData;
  String name;
  String email;
  String conversationID;
  String currentUser;

  _FriendCardState(this.friendID,  this.conversationID, this.currentUser);

  Widget get friendCard{
  return
    new GestureDetector(
      onTap: (){
        Navigator.push(
            context,MaterialPageRoute(builder: (context) => ChatScreen(name, conversationID,currentUser)));
        print(conversationID);
      },
        child:Card(
      child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ListTile(
              leading: const Icon(Icons.album),
              title: Text('${name}'),
              subtitle: Text('${email}'),
            ),
          ])
    ));
  }


  Future<FriendFetch> fetchFriendData() async {
      final response = await http.get(
          Uri.parse('http://192.168.254.198:3000/users/${friendID}'));
      FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
      if (response.statusCode == 200) {
        return friendData;
      } else{
        final response = await http.get(
            Uri.parse('http://192.168.254.198:3000/officer/${friendID}'));
        FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
        if (response.statusCode == 200) {
          return friendData;
        }else{
          final response = await http.get(
              Uri.parse('http://192.168.254.198:3000/faculty/${friendID}'));
          FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
          if (response.statusCode == 200) {
            return friendData;
          }else{
            final response = await http.get(
                Uri.parse('http://192.168.254.198:3000/responders/${friendID}'));
            FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
            if (response.statusCode == 200) {
              return friendData;
            }
          }
        }
    }
  }

  void initState() {
    super.initState();
    fetchFriendData().then((friendData){
      setState(() {
        this.name = '${friendData.fname} ${friendData.lname}';
        this.email = '${friendData.email}';

      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return new Container(
      child: friendCard,
    );
  }

}
