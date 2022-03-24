import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Chats_UI/Chat_Screen/chat_screen.dart';
import 'package:nu_ready/view/Chats_UI/Recent_Chat/friend.dart';
import 'package:http/http.dart' as http;
import 'package:nu_ready/view/Profile/profClass.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/SafetyOfficer/safetySafeOrNotCons.dart';
import 'package:nu_ready/view/signup_screen/student.dart';

import '../../constanst.dart';

class StudentListCard extends StatefulWidget {
  final String studentId;
  final String classId;
  StudentListCard(this.studentId, this.classId);

  @override
  _StudentListCardState createState() {
    return _StudentListCardState(studentId, classId);
  }
}

class _StudentListCardState extends State<StudentListCard> {
  String studentId;
  String classId;
  StudentFetch studentData;
  ProfClassFetch classData;
  String studentName;
  String classInfo;
  String type, status;
  bool types;
  _StudentListCardState(this.studentId, this.classId);
  Widget get studentListCard {
    return new Card(
        color: Colors.white,
        margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
        child: Column(
          children: <Widget>[
            ListTile(
              title: studentName == null
                  ? Text("", style: TextStyle(color: Colors.black))
                  : Text("${studentName}"),
              subtitle:
                  Text("${classInfo}", style: TextStyle(color: Colors.black)),
            ),
            ButtonBar(
              alignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                ElevatedButton.icon(
                    icon: Icon(Icons.send),
                    label: Text('MARK AS SAFE'),
                    style: ElevatedButton.styleFrom(
                        primary: kPrimaryColor,
                        shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(15)))),
                    onPressed: () {
                      if (types == false) {
                        Fluttertoast.showToast(
                            msg: "Disaster Mode is off cant send status",
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.BOTTOM,
                            backgroundColor: Colors.red,
                            textColor: Colors.white,
                            fontSize: 16.0);
                      } else {
                        setState(() {
                          status = 'I AM SAFE';
                        });
                        checkingStats();
                      }
                    }),
                ElevatedButton.icon(
                    icon: Icon(Icons.send),
                    label: Text('REQUIRES ATTENTION'),
                    style: ElevatedButton.styleFrom(
                        primary: kPrimaryColor,
                        shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(15)))),
                    onPressed: () {
                      if (types == false) {
                        Fluttertoast.showToast(
                            msg: "Disaster Mode is off cant send status",
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.BOTTOM,
                            backgroundColor: Colors.red,
                            textColor: Colors.white,
                            fontSize: 16.0);
                      } else {
                        setState(() {
                          status = 'NEED ATTENTION';
                        });
                        checkingStats();
                      }
                    }),
              ],
            )
          ],
        ));
  }

  Future<StudentFetch> getStudentData() async {
    final response = await http.get(
      Uri.parse('${usersList}${studentId}'),
    );
    print(response.statusCode);
    if (json.decode(response.body) != null) {
      StudentFetch studentFetch =
          StudentFetch.fromJson(json.decode(response.body));
      return studentFetch;
    } else {}
  }

  Future<ProfClassFetch> getClassData() async {
    final response = await http.get(
      Uri.parse('${profClassList}${classId}'),
    );
    print(response.statusCode);
    if (json.decode(response.body) != null) {
      ProfClassFetch profClassFetch =
          ProfClassFetch.fromJson(json.decode(response.body));
      return profClassFetch;
    } else {}
  }

  String date() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat('MMM-dd-yyyy').format(now);
    print(formatDate);
    return formatDate.toString();
  }

  String time() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat.jm().format(now);
    print(formatDate);
    return formatDate.toString();
  }

  Future sendStatus() async {
    Map data = {
      "name": studentName,
      "user_ID": studentId,
      "status": status,
      "date": date(),
      "time": time(),
      "building": " ",
      "floor": " ",
      "responders": "",
      "solvedAt": "",
    };
    String body = json.encode(data);
    http.Response response = await http.post(
      Uri.parse('${safeNotSafe}post'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    if (response.statusCode == 201) {
      Fluttertoast.showToast(
          msg: "Status Send Succesfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    } else {
      Fluttertoast.showToast(
          msg: "Status Send Failed",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }

  Future<SafeOrUnsafeFetch> update(status, id) async {
    Map data = {
      "status": status,
      "date": date().toString(),
      "time": time().toString(),
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('${safeNotSafe}${id}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);

    if (response.statusCode == 200) {
      Fluttertoast.showToast(
          msg: "Updated Successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    } else {
      Fluttertoast.showToast(
          msg: "Failed Update",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }

  void fetchData() async {
    final response = await http.get(Uri.parse(
        '${disasterMode}'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    print(disaster.disaster);
    print(disaster.type);
    if (response.statusCode == 200) {
      setState(() {
        type = disaster.type;
        types = disaster.disaster;
      });
    }
  }

  Future<SafeOrUnsafeFetch> checkingStats() async {
    final safe = await http
        .get(Uri.parse('${safeNotSafe}${studentId}'));
    if (!safe.body.contains(date())) {
      sendStatus();
    } else {
      Fluttertoast.showToast(
          msg: "You already submitted a request",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }



  @override
  void initState() {
    super.initState();
    fetchData();
    date();
    time();
    getStudentData().then((value) => {
          setState(() => {
                this.studentData = value,
                this.studentName = '${value.fname} ${value.lname}'
              })
        });

    getClassData().then((value) => {
          setState(() => {
                this.classData = value,
                this.classInfo = '${value.section} | ${value.room} | ${value.start} - ${value.end}'
              })
        });
  }

  @override
  Widget build(BuildContext context) {
    return new Container(
      child: studentListCard,
    );
  }
}
