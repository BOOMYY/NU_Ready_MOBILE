import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';

class inCaseOfEmergency extends StatefulWidget {
  @override
  _inCaseOfEmergencyState createState() => _inCaseOfEmergencyState();
}

class _inCaseOfEmergencyState extends State<inCaseOfEmergency> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBar,
        title: Text('IN CASE OF EMERGENCY'
        ),
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.all(20),

      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: (){

        },

        icon: Icon(Icons.add),
        backgroundColor: kPrimaryColor,
        label: Text("ADD"),


        
      ),
    );
  }
}
