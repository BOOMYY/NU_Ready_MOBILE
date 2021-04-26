import 'package:flutter/material.dart';
import 'package:nu_ready/view/Chats_UI/Chats/messages.dart';
import 'package:nu_ready/view/Chats_UI/Chat_Screen/chat_screen.dart';


class ChatsRecent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white
        ),
        child: ListView.builder(
            itemCount: chats.length,
            itemBuilder: (BuildContext context, int index){
              final Message chat = chats[index];

              return GestureDetector(
                onTap: () => Navigator.push(
                    context,MaterialPageRoute(
                    builder: (_) => ChatScreen
                      (user:chat.sender,
                    ))),
                child: Container(
                  decoration: BoxDecoration(
                      color: chat.unread ? Colors.blueGrey[50] : Colors.white
                  ),
                  margin: EdgeInsets.only(top: 10.0, bottom: 5.0, right: 15.0, left: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(chat.sender.name,style: TextStyle(fontSize:18,fontWeight: FontWeight.bold),),
                          SizedBox(height: 10.0,),
                          Container(
                              height: 30,
                              width: MediaQuery.of(context).size.width *0.60,
                              child:
                              Text(chat.chat,overflow: TextOverflow.ellipsis,)),
                        ],
                      ),
                      Column(
                        children: <Widget>[
                          Text(chat.time),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }
        ),
      ),
    );
  }
}
