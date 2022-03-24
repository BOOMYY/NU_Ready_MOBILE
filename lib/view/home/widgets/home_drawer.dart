import 'dart:convert';
import 'dart:typed_data';
import 'package:badges/badges.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:nu_ready/view/Profile/viewProfile.dart';
import 'package:nu_ready/view/Responders/reportsFetching.dart';
import 'package:nu_ready/view/SafetyOfficer/sosFetching.dart';
import 'package:nu_ready/view/home/widgets/announcementStudents.dart';
import 'package:nu_ready/view/home/widgets/home_bottom_navigator.dart';
import 'package:nu_ready/view/home/widgets/sosNotif.dart';
import 'package:nu_ready/view/home/widgets/studNotifReports.dart';
import 'package:nu_ready/view/inCaseOfEmergency/icoE.dart';
import 'package:nu_ready/view/login_screen/login.dart';
import 'package:nu_ready/view/Chats_UI/mainChatUI.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;


import '../../constanst.dart';
import 'dataPrivacyStudent.dart';

class HomeDrawer extends StatefulWidget {
//TODO function para sa picture, name, faculty no. and dagdag ng student list na list tile.

  @override
  _HomeDrawerState createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  String id = "asdas";
  String name = "ddsss";
  String studentNo = "xxx";
  String section;
  String verify = "true";
  String empID = "";
  String img;
  int notifTotalCount = 0;
  int sosNotifs = 0;
  String responderID,facultyID,studentID;
  List<ReportsFetch> _reports;
  List<SosFetch>_sos;
  @override
  void initState() {
    super.initState();
    getID().whenComplete(() => {
      updateNotifs()
    });
  }

  Future<Null> getID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    print(prefs.getString('id'));
    setState(() {
      responderID = prefs.getString("respondersID");
      facultyID = prefs.getString('ids');
      studentID = prefs.getString('id');
      name = prefs.getString("name");
      studentNo = prefs.getString("studentNo");
      img = prefs.getString("imahe");
    });
  }

  void updateNotifs() {
    fetchReport().then((temp) {
      setState(() {
        _reports = temp;
      });
    }).then((e) => {
      notificationCounter()
    });
    fetchSOS().then((sos){
      setState(() {
        _sos = sos;
      });
    }).then((value){
      SosnotificationCounter();
    });

  }


  void notificationCounter(){
    for(ReportsFetch temp in _reports){
      if((temp.status == 'RESOLVED' && temp.remarks == false)|| (temp.status == 'ATTENDED' && temp.remarks == false) ){
        notifTotalCount++;
        print("dito total notif"+notifTotalCount.toString());
      }
    }
  }

  void SosnotificationCounter(){
    for(SosFetch temp in _sos){
      if((temp.status == 'RESOLVED' && temp.remarks == false)|| (temp.status == 'ATTENDED' && temp.remarks == false)){
        sosNotifs++;
        print("dito sos notif"+sosNotifs.toString());
      }
    }
  }


  Future<List<ReportsFetch>> fetchReport() async {
    try {

      final String jsonplaceholder = "${reportsList}getByID/${responderID != null ? responderID : facultyID != null ? facultyID : studentID }";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.body);

      if (200 == response.statusCode) {
        print('something');
        final List<ReportsFetch> announce = usersFromJson(response.body);
        return announce;
      } else {
        return List<ReportsFetch>();
      }
    } catch (e) {
      return List<ReportsFetch>();
    }
  }
  Future<List<SosFetch>> fetchSOS() async {
    try {

      final String jsonplaceholder = "${sosList}getByID/${responderID != null ? responderID : facultyID != null ? facultyID : studentID }";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.body);

      if (200 == response.statusCode) {
        print('something');
        final List<SosFetch> announce = FromJson(response.body);
        return announce;
      } else {
        return List<SosFetch>();
      }
    } catch (e) {
      return List<SosFetch>();
    }
  }



  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("id");
      name = prefs.getString("name");
      studentNo = prefs.getString("studentNo");
      section = prefs.getString("sectionMo");
      verify = prefs.getString("verify");
      img = prefs.getString("imahe");
    });
    print(name);
    print(img);

  }


  Future<void> _showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Log out?'),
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
//              TODO DITO YUNG IMAGE

                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            border:
                                Border.all(color: Colors.blueAccent, width: 2),
                          ),
                          child: img == null || img == ''
                              ? Image(image: AssetImage('assets/images/no.png'))
                              : base64ToImage(img),
                          //backgroundImage: NetworkImage("https://i.pinimg.com/originals/f9/ee/d8/f9eed84134054f2cbe12f5a1365f57c5.jpg"),
                        ),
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
                              studentNo,
////                    style: ,
                            ),
                            Text(
                              'Student',
////                    style: ,
                            ),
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
                    "Chat",style: textStyleTitle,
//            style: ,)
                  ),
                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => inCaseOfEmergency()));
                  },
                  leading: new ImageIcon(
                      AssetImage("assets/icons/icons_emergency.png"),
                      color: Colors.red),
                  title: new Text(
                    "In Case Of Emergency",style: textStyleTitle,
//            style: ,)
                  ),
                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => studNotifReport()));
                  },
                  leading: notifTotalCount > 0
                      ? new Badge(
                    child: ImageIcon(
                        AssetImage("assets/icons/icons_respond_to_reports.png")),
                  )
                      : ImageIcon(AssetImage("assets/icons/icons_respond_to_reports.png")),
                  title: new Text(
                    "Your Reports",style: textStyleTitle,
//            style: ,)
                  ),
                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => sosNotif()));
                  },
                  leading: sosNotifs > 0
                      ? new Badge(
                    child: ImageIcon(
                        AssetImage("assets/icons/ic-title-request-help.png")),
                  )
                      : ImageIcon(AssetImage("assets/icons/ic-title-request-help.png")),
                  title: new Text(
                    "Your Request Help",style: textStyleTitle,
//            style: ,)
                  ),
                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => announcementPageStudent()));
                  },
                  leading: new ImageIcon(
                    AssetImage("assets/icons/icons_announcement.png"),
                  ),
                  title: new Text(
                    "Students Announcements",style: textStyleTitle,
//            style: ,)
                  ),
                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => dataPrivacyStud()));
                  },
                  leading: new ImageIcon(
                    AssetImage("assets/icons/privacy.png"),
                  ),
                  title: new Text(
                    "Data Privacy",style: textStyleTitle,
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
