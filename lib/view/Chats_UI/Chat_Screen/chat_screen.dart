import 'package:nu_ready/view/Chats_UI/User/user.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/view/Chats_UI/Chats/messages.dart';
class ChatScreen extends StatefulWidget {
  final User user;
  ChatScreen({
    this.user
  });

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  _buildMessage(Message message, bool isMe){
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
          Text(message.time),
          Text(message.chat,maxLines: 10,),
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
                textCapitalization: TextCapitalization.sentences,
                onChanged: (value){
                  setState(() {

                  });
                },
                decoration: InputDecoration.collapsed(hintText: 'Send a message....'),
              )
          ),
          IconButton(icon: Icon(Icons.send),
              iconSize: 25.0,
              onPressed: (){
              }
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.user.name),
        centerTitle: true,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: <Widget>[
            Expanded(
              child: Container(
                child: ListView.builder(
                  itemCount: chatsME.length,
                  itemBuilder: (BuildContext context,int index){
                    final Message message = chatsME[index];
                    bool isMe = message.sender.id == currentUser.id;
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
