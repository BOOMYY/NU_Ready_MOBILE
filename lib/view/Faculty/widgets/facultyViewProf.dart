import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyCons.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class facultyViewProfile extends StatefulWidget {
  @override
  _facultyViewProfileState createState() => _facultyViewProfileState();
}

class _facultyViewProfileState extends State<facultyViewProfile> {
  String id;
  String name = "Steeeeeve";
  String empNo = "xxx";
  Student student = Student('', '', 0, '', '', '', '', '');

  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("ids");
      name = prefs.getString("fullname");
      empNo = prefs.getString("empID");
    });
  }

  Future<Faculty> updateSection(String section) async {
    Map data = {
      "section": student.college,
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('http://192.168.254.198:4000/users/${id}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    SharedPreferences prefs = await SharedPreferences.getInstance();

    if (response.body != null) {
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

  @override
  void initState() {
    super.initState();
    getUserID();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("PROFILE"),
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(10),
          child: Center(
            child: Column(
              children: <Widget>[
                CircleAvatar(
                  //              TODO DITO YUNG IMAGE
                  backgroundImage: NetworkImage(
                      "https://i.pinimg.com/originals/f9/ee/d8/f9eed84134054f2cbe12f5a1365f57c5.jpg"),
                  backgroundColor: Colors.black,
                  radius: 60,
                ),
                SizedBox(
                  height: 15,
                ),
                Container(
                  width: 300,
                  child: TextField(
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white30),
                        ),
                        isDense: false,
                        contentPadding: EdgeInsets.all(10.0),
                        labelText: name),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Container(
                  width: 300,
                  child: TextField(
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white30),
                        ),
                        isDense: false,
                        contentPadding: EdgeInsets.all(10.0),
                        labelText: empNo),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        width: 120,
                        child: ElevatedButton(
                            onPressed: () {},
                            child: Text(
                              'Cancel',
                              style: TextStyle(color: Colors.black),
                            ),
                            style: ElevatedButton.styleFrom(
                              primary: Colors.white,
                              side: BorderSide(color: kPrimaryColor),
                            )),
                      ),
                      SizedBox(
                        width: 60.0,
                      ),
                      Container(
                        width: 120,
                        child: ElevatedButton(
                            onPressed: () {
//                          updateSection(section);
                            },
                            child: Text('Save'),
                            style: ElevatedButton.styleFrom(
                              primary: kPrimaryColor,
                            )),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
