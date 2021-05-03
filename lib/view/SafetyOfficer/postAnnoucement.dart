import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/SafetyOfficer/dropDown.dart';
import 'package:nu_ready/view/home/widgets/home_drawer.dart';

class postAnnouncement extends StatelessWidget {
  final maxLines = 5;

  String choose;
  List allItems=["Fire","Earthquake","Suspicious Person"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(

        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Container(
                padding: EdgeInsets.fromLTRB(40, 0, 40, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Text('Recipient',style: TextStyle(fontSize: 12),),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          primary: Colors.white30,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(5)))
                      ),
                      onPressed: () => {

                    }, child: Text(
                      'ALL',style: TextStyle(
                      color: Colors.black
                    ),
                    ),
                    ),
                    SizedBox(height: 10,),
                    Text('Subject',style: TextStyle(fontSize: 12)),
                    SizedBox(height: 10,),
                    TextField(
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)
                          )),
                          isDense: true,                      // Added this
                          contentPadding: EdgeInsets.all(5),
                           hintText: 'E.G ALERT'
                       ),
                    ),
                    SizedBox(height: 10,),
                    Text('Type of Announcement',style: TextStyle(fontSize: 12)),
                    dropDown(),
                    Text('Message',style: TextStyle(fontSize: 12)),
                    Container(
                        margin: EdgeInsets.all(5),
                        height: maxLines * 24.0,
                        decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                            color: Colors.grey,// set border color
                            width: 2.0),   // set border width
                        borderRadius: BorderRadius.all(
                            Radius.circular(10.0)), // set rounded corner radius
                         ),
                        child: TextField(
                        maxLines: maxLines,
                        decoration: InputDecoration(
                        hintText: "Enter a message",
                        fillColor: Colors.white30,
                        filled: true,
                        ),
                      ),
                    ),
                    ElevatedButton.icon(
                        icon: Icon(Icons.send),
                        label: Text('Post Announcement '),
                        style: ElevatedButton.styleFrom(
                            primary: kPrimaryColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(15)))
                        ),
                        onPressed: () => {

                        },)
                  ],
                ),
              ),
            ]
          ),
        ),

    );
  }
}
