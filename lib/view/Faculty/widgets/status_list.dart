import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Profile/studentClass.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class Status_List extends StatefulWidget {
  @override
  _Status_ListState createState() => _Status_ListState();
}

class _Status_ListState extends State<Status_List> {

  List data;
  bool _loading;

  List<StudentClassFetch> _studentClassData;
  String id;
  String fullname = "Steeeeeve";
  String empID;
  Future<Null> getFacultyUserID()async {

    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id =prefs.getString("ids");
      fullname = prefs.getString("fullname");
      empID = prefs.getString("empID");
    });
    print(fullname);
    print(id);
    print(empID);
  }

  void initState() {
    super.initState();
    _loading = true;
    getFacultyUserID();
    time();
    getStudentClassData().then((val) {
      setState(() {
        _studentClassData = val;
        _loading = false;
      });
    });
  }

  String time() {
    DateTime now = new DateTime.now();
    String formatDate =DateFormat('h:mm ').format(DateTime.now());
    print(formatDate);
    return formatDate.toString();
  }


  Future<List<StudentClassFetch>> getStudentClassData() async {

    try {
      Map data ={
        "class_id":"6171a68563d20e0999d2b59f",
      };

      String body = json.encode(data);
      http.Response response = await http.post(Uri.parse(
          'http://192.168.254.198:3000/studentClass/getByClassId'),
        headers: {'Content-Type': 'application/json; charset=utf-8'},
        body: body,
      );
      print(response.body);

      if(200 == response.statusCode){
        final List<StudentClassFetch> announce = studentClassFromJson(response.body);
        return announce;
      } else{
        return List<StudentClassFetch>();
      }}catch(e){
      return List<StudentClassFetch>();
    }
  }


  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(
        color: Colors.white,
        child: ListView.builder(
          itemCount: null == _studentClassData ? 0 : _studentClassData.length,
          itemBuilder: (context, index) {
            StudentClassFetch data = _studentClassData[index];

              return Card(
                  color: Colors.white,
                  margin: EdgeInsets.symmetric(
                      vertical: 10.0, horizontal: 20.0),
                  child: Column(
                    children: <Widget>[
                      ListTile(
                        title: Text("${data.student_id}",
                            style: TextStyle(color: Colors.black)),
                        subtitle: Text(
                            data.class_id, style: TextStyle(color: Colors.black))
                        ,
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
                              borderRadius: BorderRadius.all(Radius.circular(15)))
                              ),onPressed:
                              () {

                              }),
                              ElevatedButton.icon(
                              icon: Icon(Icons.send),
                              label: Text('REQUIRES ATTENTION'),
                              style: ElevatedButton.styleFrom(
                                  primary: kPrimaryColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(15)))
                              ),onPressed:
                              () {
                          }),
                        ],
                      )
                    ],
                  ));
            },
        ),
      ),
    );
  }
}


