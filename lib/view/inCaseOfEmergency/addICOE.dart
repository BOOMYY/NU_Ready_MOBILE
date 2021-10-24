import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/inCaseOfEmergency/icoE.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
class addICOE extends StatefulWidget {
  final String button;

  addICOE(this.button);

  @override
  _addICOEState createState(){
    return _addICOEState(button);
  }
}

class _addICOEState extends State<addICOE> {
  TextEditingController guardian = TextEditingController();
  TextEditingController number = TextEditingController();
  String numbers,guardians,id;
  final _formKey = GlobalKey<FormState>();

  final String button;
  _addICOEState(this.button);

  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id= prefs.getString("id");
    });
    print("im here" + id.toString());
  }

  Future<Student> update2() async {
    Map data = {
      "contact2": number.text,
      "guardian2": guardian.text,
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('http://192.168.254.198:3000/users/${id}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    if (response.statusCode == 200) {
      Fluttertoast.showToast(
          msg: "Updated Successfully pull to refresh to see changes",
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


  Future<Student> update() async {
    Map data = {
      "contact1": number.text,
      "guardian1": guardian.text,
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('http://192.168.254.198:3000/users/${id}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    if (response.statusCode == 200) {
      Fluttertoast.showToast(
          msg: "Updated Successfully pull to refresh to see changes",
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
  void initState(){
    super.initState();
    getUserID();
    print("im here button"+button);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        title: Text("Add Emergency Contact"),
        backgroundColor: kPrimaryColor,
      ),
      body: Container(
        child: Column(
          children: <Widget>[
            Form(
                key: _formKey,
                child: Column(children: <Widget>[
                  Padding(
                    padding: EdgeInsets.fromLTRB(10, 50, 10, 10),
                    child: buildTextFormField(
                        hintText: "Enter guardian name",
                        validator: "Enter guardian name",
                        controller: guardian,
                        ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
                    child: buildTextFormField(
                        hintText: "Enter contact number",
                        validator: "Enter contact number",
                        controller: number,
                       ),
                  ),
                ])),
            Padding(
              padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
            child:ElevatedButton(

                child: Text('Save'),
                style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    primary: kPrimaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(5)))),
                onPressed: () {
                  if (_formKey.currentState.validate()) {
                    if(button=="1"){
                      update();
                    }else if(button=="2"){
                      update2();
                    }
                  }
                }),
            )
          ],
        ),
      ),
    );
  }
}




TextFormField buildTextFormField(
    {String hintText,
    String validator,
    TextEditingController controller,
   }) {
  return TextFormField(
      textInputAction: TextInputAction.next,
      controller: controller,
      validator: (String value) {
        if (value.isEmpty) {
          return validator;
        }
      },

      decoration: InputDecoration(
        hintText: hintText,
        fillColor: Colors.white,
        filled: true,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(
            const Radius.circular(4.0),
          ),
        ),
      ));
}
