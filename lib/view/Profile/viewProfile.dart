import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
class ViewProfile extends StatefulWidget {
  @override
  _ViewProfileState createState() => _ViewProfileState();
}

class _ViewProfileState extends State<ViewProfile> {

  String id;
  String name = "Steeeeeve";
  String studentNo = "xxx";
  String section = "inf";
  String adviser = "ss";
  Student student = Student('','',0,'','','','','YES');
  bool isEnabled = false;
  Future<Null> getUserID()async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id =prefs.getString("id");
      name = prefs.getString("name");
      studentNo = prefs.getString("studentNo");
      section = prefs.getString("sectionMo");
      adviser = prefs.getString("adviser");
    });
    print(section);
  }

  Future<Student> updateSection(String section) async {
    Map data = {
      "college": student.college,
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      'http://192.168.100.48:4000/users/${id}', headers: {
      'Content-Type': 'application/json; charset=utf-8'
    },
      body: body,
    );
    print(response.body);
    SharedPreferences prefs = await SharedPreferences.getInstance();



    if(response.body!=null){
      Fluttertoast.showToast(
          msg: "Updated Successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);

    }else{
      Fluttertoast.showToast(
          msg: "Failed Update",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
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
                    backgroundImage: NetworkImage("https://i.pinimg.com/originals/f9/ee/d8/f9eed84134054f2cbe12f5a1365f57c5.jpg"),
                    backgroundColor: Colors.black,
                    radius: 60,
                  ),
                  SizedBox(height: 15,),
                  Container(
                    width: 300,
                    child: TextField(
                      enabled:  isEnabled,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white30),
                        ),
                        isDense: true,
                          contentPadding: EdgeInsets.all(8),
                          labelText: name,
                          labelStyle: TextStyle(color: isEnabled ? Colors.black : Colors.black),

                      ),
                    ),
                  ),
                  SizedBox(height: 15,),
                  Container(
                    width: 300,
                    child: TextField(
                      enabled: false,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white30),
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.all(8),
                          labelText: studentNo,
                          labelStyle: TextStyle(color: isEnabled ? Colors.black : Colors.black),
                      ),
                    ),
                  ),
                  SizedBox(height: 15,),
                  Container(
                    width: 300,
                    child: TextFormField(
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white30),
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.all(8),
                          labelText: section,
                          labelStyle: TextStyle(color: isEnabled ? Colors.black : Colors.black),
                      ),
                      onChanged: (val) {
                        setState(() {
                          student.college = val;
                        });
                      },
                    ),
                  ),
                  SizedBox(height: 15,),
                  Container(
                    width: 300,
                    child: TextField(
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white30),
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.all(8),
                          labelText: adviser
                      ),
                    ),
                  ),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: <Widget>[
                        Container(
                          width: 120,
                          child: ElevatedButton(onPressed: (){

                          }, child: Text('Cancel',style: TextStyle(color: Colors.black),),
                              style: ElevatedButton.styleFrom(
                                primary: Colors.white,
                                side: BorderSide(color: kPrimaryColor),
                              )),
                        ),
                        Container(
                          width: 120,
                          child: ElevatedButton(onPressed: (){
                            updateSection(section);
                          }, child: Text('Save'),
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
