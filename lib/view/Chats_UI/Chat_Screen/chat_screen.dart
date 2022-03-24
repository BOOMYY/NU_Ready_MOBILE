import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Chats_UI/Chat_Screen/messagesFetch.dart';
import 'package:nu_ready/view/Chats_UI/Recent_Chat/friend.dart';
import 'package:nu_ready/view/Chats_UI/Recent_Chat/recentChats.dart';
import 'package:nu_ready/view/Chats_UI/User/user.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/view/Chats_UI/Chats/messages.dart';
import 'package:http/http.dart' as http;
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../constanst.dart';
import '../mainChatUI.dart';

class ChatScreen extends StatefulWidget {
  final String friendName, conversationID, currentUser;

  ChatScreen(this.friendName, this.conversationID, this.currentUser);

  @override
  _ChatScreenState createState() {
    return _ChatScreenState( friendName, conversationID, currentUser);
  }
}

class _ChatScreenState extends State<ChatScreen> {
  final String friendName, conversationID, currentUser;
  String id,names,usersName,ids,officerID,respondersID;
  String newMessage;
  List<MessagesFetch> _messages;
  _ChatScreenState(this.friendName, this.conversationID, this.currentUser);
  var newMessageController = TextEditingController();
  String friendID;


  @override
  void initState() {
    super.initState();
    fetchDisasterData();
    fetchMessages().then((value) {
      setState(() {
        _messages = value;
      });
    });
    print('CurrentUser: ' + currentUser.toString());
    print('FRIEND: ' + friendName);
//    print('Conversation: ' + conversationID);

  }

  @override
  void dispose(){
    super.dispose();
    fetchMessages();
  }

  Future<List<MessagesFetch>> fetchMessages() async {
    try {
      final String jsonplaceholder = "${messageList}/${conversationID}";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.statusCode);
      if(200 == response.statusCode){
        final List<MessagesFetch> messages = messagesFromJson(response.body);
        return messages;
      } else{
        return List<MessagesFetch>();
      }}catch(e){
      return List<MessagesFetch>();
    }
  }


  Future save() async {
    Map data = {
      "conversationId":conversationID,
      "sender":currentUser,
      "text":newMessage
    };
    String body = json.encode(data);
    http.Response response = await http.post(Uri.parse(
        '${messageList}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    if (response.statusCode == 200) {
      fetchMessages().then((value) {
        setState(() {
          _messages = value;
        });
      });
    }
  }






  _buildMessage(MessagesFetch message, bool isMe){

    return Container(
      margin: isMe
          ? EdgeInsets.only(
          top: 10.0,
          bottom: 10.0,
          left: 80.0)
          : EdgeInsets.only(
          top: 10.0,
          bottom: 10.0,
          right: 80.0
      ) ,
      padding: EdgeInsets.symmetric(horizontal: 25.0,vertical: 15.0),
      decoration: BoxDecoration(
        color: isMe ? Colors.blueAccent : Colors.grey[600],
        borderRadius: isMe ? BorderRadius.only(
          topLeft: Radius.circular(15.0),
          bottomLeft: Radius.circular(15.0),
        ) :BorderRadius.only(
          topRight: Radius.circular(15.0),
          bottomRight: Radius.circular(15.0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          //Text(message.time),
          Text(message.text == null? '' :message.text,maxLines: 10,style: TextStyle(color: Colors.white),),
        ],
      ),
    );
  }
  _buildMessageComposer(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      height: 70.0,
      color: Colors.white,
      child: Row(
        children: <Widget>[
          Icon(Icons.message,size: 25.0,),



          Expanded(
              child: TextField(
                controller: newMessageController,
                textCapitalization: TextCapitalization.sentences,
                onChanged: (value){
                  setState(() {
                    newMessage = value;
                  });
                },
                decoration: InputDecoration.collapsed(hintText: 'Send a message....'),
              )
          ),
          IconButton(icon: Icon(Icons.send),
              iconSize: 25.0,
              onPressed: (){
            if(!newMessage.isEmpty){
              save().then((value) {
                setState(() {
                  newMessageController.clear();
                });
              });
              }})

        ],
      ),
    );
  }

  Future<FriendFetch> fetchFriendData() async {
    final response = await http.get(
        Uri.parse('${usersList}${friendID}'));
    FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
    if (response.statusCode == 200) {
      return friendData;
    } else{
      final response = await http.get(
          Uri.parse('${officerList}${friendID}'));
      FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
      if (response.statusCode == 200) {
        return friendData;
      }else{
        final response = await http.get(
            Uri.parse('${facultyList}${friendID}'));
        FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
        if (response.statusCode == 200) {
          return friendData;
        }else{
          final response = await http.get(
              Uri.parse('${respondersList}${friendID}'));
          FriendFetch friendData = FriendFetch.fromJson(json.decode(response.body));
          if (response.statusCode == 200) {
            return friendData;
          }
        }
      }
    }
  }


  String date() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat('MMM-dd-yyyy').format(now);
    print(formatDate);
    return formatDate.toString();
  }

  Future<Null> getUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("id");
      names = prefs.getString("name");
    });

  }

  Future<Null> getFacultyID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      ids=prefs.getString("ids");
      usersName=prefs.getString('fullname');
    });
  }
  Future<Null> getResponders() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      respondersID=prefs.getString("respondersID");
      usersName=prefs.getString('fullname');
    });

  }
  Future<Null> getOfficerID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      officerID=prefs.getString('officerID');
      usersName=prefs.getString('fullname');
    });
  }

  void fetchDisasterData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    getUserName();
    getOfficerID();
    getFacultyID();
    getResponders();
    final response = await http.get(Uri.parse(
        '${disasterMode}'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(Uri.parse('${safeNotSafe}${id!=null?id:ids!=null?ids:respondersID!=null?respondersID:officerID!=null?officerID:''}'));
    print(disaster.disaster);
    print("pumpasok sa safe.body ${safe.body.contains(date())}");
//    print("checking" + disaster.date);
    print(prefs.getBool('one'));
    if (response.statusCode == 200) {
      print("ditoooooooooo pumapasok");
      if (disaster.disaster == true && (!safe.body.contains(date()))) {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          await showDialog<String>(
            barrierDismissible: false,
            context: context,
            builder: (BuildContext context) =>
            new safeUnsafe(
            ),
          );
        });
      } else {

      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(friendName),
        backgroundColor: kPrimaryColor,
        centerTitle: true,
        leading:
          IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: (){
              fetchDisasterData();
              Navigator.pop(context);
            },
          )

      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: <Widget>[
            Expanded(
              child: Container(
                child: ListView.builder(
                  itemCount: null == _messages?0: _messages.length,
                  itemBuilder: (BuildContext context,int index){
                    final MessagesFetch message = _messages[index];
                    bool isMe = message.senderID == currentUser;
                    return _buildMessage(message, isMe);
                  },
                ),
              ),
            ),
            _buildMessageComposer()
          ],
        ),
      ),
    );
  }
}
