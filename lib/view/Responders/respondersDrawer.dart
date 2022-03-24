import 'dart:convert';
import 'dart:typed_data';
import 'package:badges/badges.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:nu_ready/view/Responders/reportsFetching.dart';
import 'package:nu_ready/view/Responders/respondersReports.dart';
import 'package:nu_ready/view/Responders/respondersSOS.dart';
import 'package:nu_ready/view/SafetyOfficer/officerListSOS.dart';
import 'package:nu_ready/view/SafetyOfficer/safetySafeOrNot.dart';
import 'package:nu_ready/view/SafetyOfficer/safetySafeOrNotCons.dart';
import 'package:nu_ready/view/SafetyOfficer/sosFetching.dart';
import 'package:nu_ready/view/home/widgets/dataPrivacyStudent.dart';
import 'package:nu_ready/view/home/widgets/sosNotif.dart';
import 'package:nu_ready/view/home/widgets/studNotifReports.dart';
import 'package:nu_ready/view/login_screen/login.dart';
import 'package:nu_ready/view/Chats_UI/mainChatUI.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../constanst.dart';
import 'announcementResponders.dart';

class respondersDrawer extends StatefulWidget {
//TODO function para sa picture, name, faculty no. and dagdag ng student list na list tile.

  @override
  _respondersDrawerState createState() => _respondersDrawerState();
}

class _respondersDrawerState extends State<respondersDrawer> {
  String id = "asdas";
  String name = "STEVEEE";
  String studentNo = "xxx";
  String section;
  String verify = "true";
  String empID = "";
  String img;
  List<ReportsFetch> _reports;
  List<SafeOrUnsafeFetch> _safeStat;
  List<SosFetch> _helpReq;
  List<SosFetch> _sos;
  List<ReportsFetch> _notifTotal;
  int reportsCount = 0;
  int safeNotSafeCount = 0;
  int helpRequestCount = 0;
  int notifTotalCount = 0;
  int sosNotifs = 0;
  String responderID, facultyID, studentID;
  @override
  void initState() {
    super.initState();
    getUserID().whenComplete(() => updateNotifs());
  }

  void notificationCounter() {
    for (ReportsFetch temp in _notifTotal) {
      if ((temp.status == 'RESOLVED' && temp.remarks == false) ||
          (temp.status == 'ATTENDED' && temp.remarks == false)) {
        notifTotalCount++;
        print("dito total notif" + notifTotalCount.toString());
      }
    }
  }

  void SosnotificationCounter() {
    for (SosFetch temp in _sos) {
      if ((temp.status == 'RESOLVED' && temp.remarks == false) ||
          (temp.status == 'ATTENDED' && temp.remarks == false)) {
        sosNotifs++;
        print("dito sos notif" + sosNotifs.toString());
      }
    }
  }

  Future<List<ReportsFetch>> fetchReports() async {
    try {
      final String jsonplaceholder =
          "${reportsList}getByID/${id != null ? id : facultyID != null ? facultyID : studentID}";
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
      final String jsonplaceholder =
          "${sosList}getByID/${id != null ? id : facultyID != null ? facultyID : studentID}";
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

  void updateNotifs() {
    fetchReport().then((temp) {
      setState(() {
        _reports = temp;
      });
    }).then((e) => {reportsCounter()});

    fetchSafeUnsafe()
        .then((temp) => {
              setState(() {
                _safeStat = temp;
              })
            })
        .then((e) => safeNotSafeCounter());

    fetchHelpRequest()
        .then((temp) => {
              setState(() {
                _helpReq = temp;
              })
            })
        .then((e) => helpRequestCounter());

    fetchReports().then((temp) {
      setState(() {
        _notifTotal = temp;
      });
    }).then((e) => {notificationCounter(),
    print("dito notif  total"+notifTotalCount.toString())});

    fetchSOS().then((sos) {
      setState(() {
        _sos = sos;
      });
    }).then((value) {
      SosnotificationCounter();
      print("dito sos  total"+sosNotifs.toString());});
  }

  void reportsCounter() {
    for (ReportsFetch temp in _reports) {
      if (!(temp.status == 'RESOLVED' || temp.status == 'ATTENDED')) {
        reportsCount++;
        print(reportsCount);
      }
    }
  }

  Future<List<ReportsFetch>> fetchReport() async {
    try {
      final String jsonplaceholder = "$reportsList";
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

  void safeNotSafeCounter() {
    for (SafeOrUnsafeFetch temp in _safeStat) {
      if (!(temp.status == 'RESOLVED' || temp.status == 'ATTENDED')) {
        safeNotSafeCount++;
        print(safeNotSafeCount);
      }
    }
  }

  Future<List<SafeOrUnsafeFetch>> fetchSafeUnsafe() async {
    try {
      final String jsonplaceholder = "$safeNotSafe";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.body);

      if (200 == response.statusCode) {
        print('something');
        final List<SafeOrUnsafeFetch> announce = usersFromJsons(response.body);
        return announce;
      } else {
        return List<SafeOrUnsafeFetch>();
      }
    } catch (e) {
      return List<SafeOrUnsafeFetch>();
    }
  }

  void helpRequestCounter() {
    for (SosFetch temp in _helpReq) {
      if (!(temp.status == 'RESOLVED' || temp.status == 'ATTENDED')) {
        helpRequestCount++;
        print(helpRequestCount);
      }
    }
  }

  Future<List<SosFetch>> fetchHelpRequest() async {
    try {
      final String jsonplaceholder = "$sosList";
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
      id = prefs.getString("respondersID");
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
                print("EXIIIIIIIIIIIIT: ${prefs.getString("respondersID")}");
                print(
                    "EXIIIIIIIIIIIIT responders: ${prefs.getString("fullname")}");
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
                            border:
                                Border.all(color: Colors.blueAccent, width: 2),
                          ),
                          child: img == null || img == ""
                              ? Image(image: AssetImage('assets/images/no.png'))
                              : base64ToImage(img),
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
                              empID,
////                    style: ,
                            ),
                            Text('Responder')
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
                    "Chat", style: textStyleTitle,
//            style: ,)
                  ),
                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => reportsPage()));
                  },
                  leading: reportsCount > 0
                      ? new Badge(
                          child: ImageIcon(AssetImage(
                              "assets/icons/icons_respond_to_reports.png")),
                        )
                      : ImageIcon(AssetImage(
                          "assets/icons/icons_respond_to_reports.png")),
                  title: new Text(
                    "Respond to Reports", style: textStyleTitle,
//            style: ,)
                  ),
                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => SosPage()));
                  },
                  leading: helpRequestCount > 0
                      ? Badge(
                          child: new ImageIcon(AssetImage(
                              "assets/icons/ic-title-request-help.png")),
                        )
                      : ImageIcon(
                          AssetImage("assets/icons/ic-title-request-help.png")),
                  title: new Text(
                    "Respond to Help Request", style: textStyleTitle,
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
                  leading: safeNotSafeCount > 0
                      ? Badge(
                          child: new ImageIcon(
                              AssetImage("assets/icons/icons_safety_list.png")),
                        )
                      : ImageIcon(
                          AssetImage("assets/icons/icons_safety_list.png")),
                  title: new Text(
                    "Safe or Not Safe List", style: textStyleTitle,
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
                            builder: (context) => announcementPageResponder()));
                  },
                  leading: new ImageIcon(
                      AssetImage("assets/icons/icons_announcement.png")),
                  title: new Text(
                    "Responders Announcements", style: textStyleTitle,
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
                    "Data Privacy", style: textStyleTitle,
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
