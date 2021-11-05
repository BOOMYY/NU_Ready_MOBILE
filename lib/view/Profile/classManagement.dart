import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Chats_UI/mainChatUI.dart';
import 'package:nu_ready/view/Profile/addClass.dart';
import 'package:nu_ready/view/Profile/classCard.dart';
import 'package:nu_ready/view/Profile/profClass.dart';
import 'package:nu_ready/view/Profile/studentClass.dart';
import 'package:http/http.dart' as http;
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'addClassList.dart';

class ClassManagement extends StatefulWidget {
  @override
  _ClassManagementState createState() => _ClassManagementState();
}

class _ClassManagementState extends State<ClassManagement> {
  List<StudentClassFetch> stud;
  String id;
  String studentClass;


  @override
  void initState() {
    fetchClass();
    super.initState();
    fetchClass().then((value) {
      setState(() {
        stud = value;

      });
    });

  }

  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("id");

    });

  }
  Future<StudentFetch> getStudentData() async {
    final response = await http.get(
      Uri.parse('http://192.168.1.6:3000/users/${id}'),
    );
    print(response.statusCode);
    if (json.decode(response.body) != null) {
      StudentFetch studentFetch =
      StudentFetch.fromJson(json.decode(response.body));
      return studentFetch;
    } else {}
  }

  Future<List<StudentClassFetch>> fetchClass() async {
    try {
      final String jsonplaceholder = "http://192.168.1.6:3000/studentClass/";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.body);

      if(200 == response.statusCode){
        final List<StudentClassFetch> student = classFromJson(response.body);
        return student;
      } else{
        return List<StudentClassFetch>();
      }}catch(e){
      return List<StudentClassFetch>();
    }
  }


  Future<List<StudentClassFetch>> getStudentClassData() async {

    try {
      Map data ={
        "student_id":"${studentClass}",
      };
      String body = json.encode(data);
      http.Response response = await http.post(Uri.parse(
          'http://192.168.1.6:3000/studentClass/getByStudentID'),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
          itemCount: null ==stud?0:stud.length,
          itemBuilder: (context,index){
            StudentClassFetch data = stud[index];
            return ClassCard(data.student_id, data.class_id);
//              Card(
//                child:Padding(
//                  padding: EdgeInsets.all(20),
//                  child: Row(
//                    children: [
//                      Image(
//                        image: AssetImage('assets/icons/icPhone.png'),
//                        width: 80,
//                        height: 80,
//                      ),
//                      Expanded(
//                          flex: 4,
//                          child: Column(
//                              mainAxisSize: MainAxisSize.min,
//                              crossAxisAlignment: CrossAxisAlignment.start,
//                              children: <Widget>[
//                              Text(
//                                  "${studs.class_id}",
//                                  style: TextStyle(
//                                      color: Colors.black, fontSize: 20),
//                                ),
//                               Text(
//                                  "${studs.student_id}",
//                                  style: TextStyle(
//                                      color: Colors.black, fontSize: 12),
//                                )
//                              ])),
//                    ],
//                  ),
//                ),
//            );
          }),
      floatingActionButton:  FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
              context,MaterialPageRoute(builder: (context) => AddClass()));
          // Add your onPressed code here!
        },
        icon: Icon(Icons.add),
        label: Text("ADD"),
        backgroundColor: kPrimaryColor,),
    );
  }
}
