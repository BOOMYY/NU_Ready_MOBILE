import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Chats_UI/Recent_Chat/recentChats.dart';

class MainChatUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBar,
        title: Text('CHAT'),
        centerTitle: true,
      ),
      body: Column(
        children: <Widget>[
          ChatsRecent(),
        ],
      ),
    );
  }
}
