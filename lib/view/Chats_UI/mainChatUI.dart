import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Chats_UI/Recent_Chat/recentChats.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';

import 'Chat_Screen/recipientChat.dart';

class MainChatUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBar,
        title: Text('CHAT',style: textStyleTitle,),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.border_color_outlined,
              color: Colors.white,
            ),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=> recipientChat()));
//              showDialog(
//                  barrierDismissible: false,
//                  context: context,
//                  builder: (BuildContext context) {
//                    return updateDialog();
//                  }).then((_) => setState((){
//                getUserID();
//              }));
            },
          )
        ],
      ),
      body: Column(
        children: <Widget>[
          Convo(),
        ],
      ),
    );
  }
}
