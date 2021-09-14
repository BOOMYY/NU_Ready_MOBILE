import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Chats_UI/mainChatUI.dart';
import 'package:nu_ready/view/Profile/addClass.dart';

class ClassManagement extends StatefulWidget {
  @override
  _ClassManagementState createState() => _ClassManagementState();
}

class _ClassManagementState extends State<ClassManagement> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            children: <Widget>[

            ],
          ),
        ),
      ),
      floatingActionButton:  FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
              context,MaterialPageRoute(builder: (context) => addClass()));
          // Add your onPressed code here!
        },
        icon: Icon(Icons.add),
        label: Text("ADD"),
        backgroundColor: kPrimaryColor,),
    );
  }
}
