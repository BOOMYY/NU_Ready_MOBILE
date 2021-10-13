import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:nu_ready/view/Chats_UI/Chats/messages.dart';
import 'package:nu_ready/view/Chats_UI/Chat_Screen/chat_screen.dart';
import 'package:http/http.dart' as http;
import 'package:nu_ready/view/Chats_UI/Recent_Chat/friend.dart';
import 'package:nu_ready/view/Chats_UI/Recent_Chat/friendCard.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'conversationFetch.dart';


class Convo extends StatefulWidget {
  @override
  _ConvoState createState() => _ConvoState();
}

class _ConvoState extends State<Convo> {
  List<ConversationFetch> _conversation;
  String _currentUser;
  String friendID;
  FriendFetch friendData;

  void initState() {
    super.initState();

    getCurrentUser().then((user){
      setState(() {
        _currentUser = user;
            //user;
      });
      fetchConversation().then((conversation) {
        setState(() {
          _conversation = conversation;
        });
      });
    });
  }

  Future<FriendFetch> fetchFriendData() async {
    try {
      final response = await http.get(
          Uri.parse('http://192.168.254.198:3000/users/${friendID}'));
      FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
      print(friendData.fname);
      if (response.statusCode == 200) {
        return friendData;
      }
    } catch (e) {
      final response = await http.get(
          Uri.parse('http://192.168.254.198:3000/officer/${friendID}'));
      FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
      print(friendData.fname);
      if (response.statusCode == 200) {
        return friendData;
      }
    }
  }

  Future<String> getCurrentUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String currentUser;

    if (prefs.getString('id') != null) {
      currentUser = prefs.getString('id');
    }else if(prefs.getString('ids') != null){
      currentUser = prefs.getString('ids');
    }else if (prefs.getString('officerID') != null){
      currentUser = prefs.getString('officerID');
    }
    else{
      currentUser = prefs.getString('respondersID');
    }
    return currentUser;
  }


  Future<List<ConversationFetch>> fetchConversation() async {
    try {
      final String jsonplaceholder = "http://192.168.254.198:3000/conversation/${_currentUser}";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.statusCode);
      if(200 == response.statusCode){
        final List<ConversationFetch> conversation = conversationFromJson(response.body);
        return conversation;
      } else{
        return List<ConversationFetch>();
      }}catch(e){
      return List<ConversationFetch>();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white
        ),
        child:
        _conversation?.isEmpty ?? true ?
        Center(
          child:
          SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Image.asset('assets/images/1/empty_inbox.png',height: 250,width: 250,),
                Text("There are no new messages",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black54,
                  ),),
                Text("it seems no message in your box",style: TextStyle(color: Colors.grey,fontSize: 14),),
              ],
            ),
          ),
        ): ListView.builder(
            itemCount: null == _conversation ? 0 : _conversation.length,
            itemBuilder: (BuildContext context, int index){
              ConversationFetch chat = _conversation[index];

              friendID = _currentUser == chat.members[0] ? chat.members[1] :chat.members[0];

              return FriendCard(friendID, _conversation[index].conversationID,_currentUser);
            }
        ),
      ),
    );
  }
}
