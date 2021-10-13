import 'dart:convert';

import 'package:nu_ready/view/Chats_UI/Chat_Screen/messagesFetch.dart';
import 'package:nu_ready/view/Chats_UI/User/user.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/view/Chats_UI/Chats/messages.dart';
import 'package:http/http.dart' as http;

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
  String newMessage;
  List<MessagesFetch> _messages;
  _ChatScreenState(this.friendName, this.conversationID, this.currentUser);
  var newMessageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchMessages().then((value) {
      setState(() {
        _messages = value;
      });
    });
    print('CurrentUser: ' + currentUser.toString());
    print('FRIEND: ' + friendName);
    print('Conversation: ' + conversationID);

  }

  @override
  void dispose(){
    super.dispose();
    fetchMessages();
  }

  Future<List<MessagesFetch>> fetchMessages() async {
    try {
      final String jsonplaceholder = "http://192.168.254.198:3000/message/${conversationID}";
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
        'http://192.168.254.198:3000/message'),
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
        color: isMe ? Colors.blueAccent : Colors.blueGrey[50],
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
          Text(message.text == null? '' :message.text,maxLines: 10,),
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
          IconButton(icon: Icon(Icons.photo),
              iconSize: 25.0,
              onPressed: (){
              }
          ),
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
              }}
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(friendName),
        centerTitle: true,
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
