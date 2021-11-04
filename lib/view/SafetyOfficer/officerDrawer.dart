import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:nu_ready/view/Profile/viewProfile.dart';
import 'package:nu_ready/view/Responders/respondersReports.dart';
import 'package:nu_ready/view/SafetyOfficer/announcementOfficer.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterMode.dart';
import 'package:nu_ready/view/SafetyOfficer/officerListSOS.dart';
import 'package:nu_ready/view/SafetyOfficer/safetySafeOrNot.dart';
import 'package:nu_ready/view/home/widgets/home_bottom_navigator.dart';
import 'package:nu_ready/view/login_screen/login.dart';
import 'package:nu_ready/view/Chats_UI/mainChatUI.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class OfficerDrawer extends StatefulWidget {
//TODO function para sa picture, name, faculty no. and dagdag ng student list na list tile.

  @override
  _OfficerDrawerState createState() => _OfficerDrawerState();
}

class _OfficerDrawerState extends State<OfficerDrawer> {
  String id = "asdas";
  String name = "STEVEEE";
  String studentNo = "xxx";
  String section;
  String verify = "true";
  String empID = "";
  String img;
  @override
  void initState() {
    super.initState();
    getUserID();
  }

  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("officerID");
      name = prefs.getString("fullname");
      empID = prefs.getString("empID");
      img = prefs.getString("imahe");
    });
    print(id);
    print(name);
    print(empID);
  }

  Future<void> _showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sign in'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListBody(
                  children: const <Widget>[
//                    Icon(Icons.email,size: 24.0,),
                    SizedBox(
                      height: 10.0,
                    ),
                    Text('Are you sure you want to log out?'),
                  ],
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Log out'),
              onPressed: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                prefs.clear();
                print("EXIIIIIIIIIIIIT: ${prefs.getString("id")}");
                print("EXIIIIIIIIIIIIT name: ${prefs.getString("name")}");
                print(
                    "EXIIIIIIIIIIIIT student num: ${prefs.getString("studentNo")}");
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
                  builder: (BuildContext context) {
                    return loginPage();
                  },
                ), (route) => false);
              },
            ),
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Uint8List bytesImage;
  Image base64ToImage(String img) {
    print(img);
    String imgString = img;
    bytesImage = Base64Decoder().convert(imgString);
    return Image.memory(bytesImage);
  }

  @override
  Widget build(BuildContext context) {
//    StudentFetch user = _users[0];
//    print(user);
    return Drawer(
      // column holds all the widgets in the drawer
      child: Column(
        children: <Widget>[
          Expanded(
            // ListView contains a group of widgets that scroll inside the drawer
            child: ListView(
              children: <Widget>[
                new DrawerHeader(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey,
                        width: 1.0,
                      ),
                    ),
                    color: Colors.white,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colors.blueAccent, width: 2),
                            ),
                            child: img == null || img == ""
                                ? Image(
                                    image: AssetImage('assets/images/no.png'))
                                : base64ToImage(img)),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            const SizedBox(height: 50),
//                    TODO DITO YUNG NAME
                            Text(name
//                    style: ,
                                ),
                            const SizedBox(height: 4),
//                    TODO DITO NAMAN STUDENT NUMBER
                            Text(
                              empID,
////                    style: ,
                            ),
                            Text(
                              'Safety Officer'
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => MainChatUI()));
                  },
                  leading:
                      new ImageIcon(AssetImage("assets/icons/icons_inbox.png")),
                  title: new Text(
                    "Inbox",style: textStyleTitle,
//            style: ,)
                  ),
                ),
//                new ListTile(
//                  onTap: () {
//                    Navigator.push(
//                        context,
//                        MaterialPageRoute(
//                            builder: (context) => disasterMode()));
//                  },
//                  leading: new ImageIcon(
//                    AssetImage("assets/icons/icons_disaster_mode.png"),
//                    color: Colors.red,
//                  ),
//                  title: new Text(
//                    "Disaster Mode",
////            style: ,)
//                  ),
//                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => SosPage()));
                  },
                  leading: new ImageIcon(
                      AssetImage("assets/icons/ic-title-request-help.png")),
                  title: new Text(
                    "SOS Request List",style: textStyleTitle,
//            style: ,)
                  ),
                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => reportsPage()));
                  },
                  leading: new ImageIcon(
                      AssetImage("assets/icons/icons_respond_to_reports.png")),
                  title: new Text(
                    "Report Request List",style: textStyleTitle,
//            style: ,)
                  ),
                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SafetyOfficerSafeOrNot()));
                  },
                  leading: new ImageIcon(
                      AssetImage("assets/icons/icons_safety_list.png")),
                  title: new Text(
                    "Safe or Not Safe List",style: textStyleTitle,
//            style: ,)
                  ),
                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => announcementPageOfficer()));
                  },
                  leading: new ImageIcon(
                      AssetImage("assets/icons/icons_announcement.png")),
                  title: new Text(
                    "Officer Announcements",style: textStyleTitle,
//            style: ,)
                  ),
                ),
              ],
            ),
          ),
          // This container holds the align
          Container(
              // This align moves the children to the bottom
              child: Align(
                  alignment: FractionalOffset.bottomCenter,
                  child: Container(
                      child: Column(
                    children: <Widget>[
                      new ListTile(
                        leading: const Icon(
                          CupertinoIcons.square_arrow_left,
                          color: Colors.red,
                        ),
                        title: new Text(
                          'Log out',
                          style: TextStyle(
                            color: Colors.red,
                          ),
                        ),
                        onTap: () {
                          _showMyDialog();
                        },
                      )
                    ],
                  ))))
        ],
      ),
    );
  }
}
