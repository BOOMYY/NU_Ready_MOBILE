import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:nu_ready/view/Chats_UI/Chat_Screen/chat_screen.dart';
import 'package:nu_ready/view/Chats_UI/Recent_Chat/friend.dart';
import 'package:http/http.dart' as http;

import 'conversationFetch.dart';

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
  String friend;

  _FriendCardState(this.friendID,  this.conversationID, this.currentUser);

  Widget get friendCard{
  return
    new GestureDetector(
      onTap: (){
        Navigator.push(
            context,MaterialPageRoute(builder: (context) => ChatScreen(name, conversationID,currentUser)));
        print(conversationID);
      },child:Slidable(
        actionPane: SlidableDrawerActionPane(),
        secondaryActions: <Widget>[
          IconSlideAction(
            caption: 'Delete',
            color: Colors.red,
            icon: Icons.delete,
            onTap: (){
                deleteConvo().then((value) => _refreshChat());
                
            },
          )
        ],
        child:Card(
      child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ListTile(
              leading: const Icon(Icons.message),
              title: name==null?Text('Loading'):Text('${name}'),
              subtitle: email==null?Text('Loading'):Text('${email}'),
            ),
          ])
    )));
  }


  Future<FriendFetch> fetchFriendData() async {
      final response = await http.get(
          Uri.parse('http://192.168.1.6:3000/users/${friendID}'));
      FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
      if (response.statusCode == 200) {
        return friendData;
      } else{
        final response = await http.get(
            Uri.parse('http://192.168.1.6:3000/officer/${friendID}'));
        FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
        if (response.statusCode == 200) {
          return friendData;
        }else{
          final response = await http.get(
              Uri.parse('http://192.168.1.6:3000/faculty/${friendID}'));
          FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
          if (response.statusCode == 200) {
            return friendData;
          }else{
            final response = await http.get(
                Uri.parse('http://192.168.1.6:3000/responders/${friendID}'));
            FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
            if (response.statusCode == 200) {
              return friendData;
            }
          }
        }
    }
  }

  Future<ConversationFetch> deleteConvo()async{
    final response = await http.delete(Uri.parse('http://192.168.1.6:3000/conversation/${conversationID}'));
    ConversationFetch convoData = ConversationFetch.fromJson(json.decode(response.body));
    if(response.statusCode==200){
      _refreshChat();
      Fluttertoast.showToast(
          msg: "Deleted Successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }

  Future<Null> _refreshChat() async {
    return fetchFriendData().then((friendData){
      setState(() {
        this.name = '${friendData.fname} ${friendData.lname}';
        this.email = '${friendData.email}';
      });
    });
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
