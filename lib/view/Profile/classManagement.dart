import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Chats_UI/mainChatUI.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/Profile/addClass.dart';
import 'package:nu_ready/view/Profile/classCard.dart';
import 'package:nu_ready/view/Profile/profClass.dart';
import 'package:nu_ready/view/Profile/studentClass.dart';
import 'package:http/http.dart' as http;
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constanst.dart';
import 'addClassList.dart';

class ClassManagement extends StatefulWidget {
  @override
  _ClassManagementState createState() => _ClassManagementState();
}

class _ClassManagementState extends State<ClassManagement> {
  List<StudentClassFetch> stud;
  List<ProfClassFetch> prof;
  String id;
  String studentClass;

  @override
  void initState() {

    super.initState();
    getUserID().whenComplete(() => getStudentClassData().then((value) {
      setState(() {
        stud = value;
      });
    }));
    fetchDisasterData();
  }

  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("id");
    });
  }


  Future<List<StudentClassFetch>> getStudentClassData() async {
      print(id);
    try {

      Map data ={
        "student_id":"${id}",
      };
      String body = json.encode(data);
      http.Response response = await http.post(Uri.parse(
          '${studClassList}getByStudentID'),
        headers: {'Content-Type': 'application/json; charset=utf-8'},
        body: body,
      );
      print("RESPONSE BODY"+response.body);
      print(response.statusCode);
      if(200 == response.statusCode){
        print("asdoasnda");
        final List<StudentClassFetch> studentData = classFromJson(response.body);
        print(studentData);
        return studentData;
      } else{
        return List<StudentClassFetch>();
      }}catch(e){
      print(e);
      return List<StudentClassFetch>();

    }
  }

  void fetchDisasterData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    getUserID();
    final response = await http.get(Uri.parse(
        '${disasterMode}'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(Uri.parse('${safeNotSafe}${id}'));
    print(disaster.disaster);
    print("pumpasok sa safe.body ${safe.body.contains(date())}");
    print(prefs.getBool('one'));
    if (response.statusCode == 200) {
      print("ditoooooooooo pumapasok");
      if (disaster.disaster == true && (!safe.body.contains(date()))) {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          await showDialog<String>(
            barrierDismissible: false,
            context: context,
            builder: (BuildContext context) =>
            new safeUnsafe(
            ),
          );
        });
      } else {

      }
    }
  }
  Future<Null> refreshClass()async{
    return  getUserID().whenComplete(() => getStudentClassData().then((value) {
      setState(() {
        stud = value;
      });
    }));
  }

  String date() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat('MMM-dd-yyyy').format(now);
    print(formatDate);
    return formatDate.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
       onRefresh: refreshClass,
        child: ListView.builder(
            itemCount: null == stud ? 0 : stud.length,
            itemBuilder: (context, index) {
              StudentClassFetch data = stud[index];
              return ClassCard(data.student_id, data.class_id);
            }),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => AddClass()));
          // Add your onPressed code here!
        },
        icon: Icon(Icons.add),
        label: Text("ADD"),
        backgroundColor: kPrimaryColor,
      ),
    );
  }
}
