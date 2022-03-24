import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';

import 'constants.dart';
import 'package:http/http.dart' as http;

class newPasswordPage extends StatefulWidget {
  String userID, userType;

  newPasswordPage(this.userID, this.userType);
  @override
  _newPasswordPageState createState() =>
      _newPasswordPageState(userID, userType);
}

class _newPasswordPageState extends State<newPasswordPage> {
  String userID, userType;

  _newPasswordPageState(this.userID, this.userType);

  TextEditingController _passwordController = new TextEditingController();
  TextEditingController _confirmpassController = new TextEditingController();
  GlobalKey<FormState> _formKeys = GlobalKey<FormState>();

  Future<bool> update() async {
    Map data = {
      "password": _passwordController.text,
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('https://nureadyserver.herokuapp.com/${userType}/${userID}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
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
          msg: "Failed to Update",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: Text('Enter New Password'),
      ),
      body: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: <Widget>[
              Form(
                key: _formKeys,
                child: Column(children: <Widget>[
                  TextFormField(
                      decoration: InputDecoration(hintText:'Enter Password'),
                      textInputAction: TextInputAction.next,
                      controller: _passwordController,
                      obscureText: true,
                      onChanged: (value) {
                        //verifyOTP(),
                      },
                      validator: (value) {
//                  print(verified.runtimeType);
//                  print(verified);
                        if (value.isEmpty) {
                          return 'Password Cant be Empty';
//                  }
                        } else if (!value.contains(RegExp(
                            r'^(?=.*\d)(?=.*[a-z])(?=.*[A-Z])[\w~@#$%^&*+=`|{}:;!.?\"()\/\\[\]-]{8,25}$')))
                          return 'must contain at least 8 characters\n 1 number 1 uppercase \n and lowercase letter';
                      },
                      ),
                  SizedBox(
                    height: 10,
                  ),
                  TextFormField(
                      decoration: InputDecoration(hintText:'Confirm Password'),
                      textInputAction: TextInputAction.next,
                      controller: _confirmpassController,
                      obscureText: true,
                      onChanged: (value) {
                        //verifyOTP(),
                      },
                      validator: (value) {
//                  print(verified.runtimeType);
//                  print(verified);
                        if (value.isEmpty) {
                          return 'Password Cant be Empty';
//                  }else if(){

                        } else if (value != _passwordController.text) {
                          return 'Password did not match';
                        }
                      },
                     ),
                  SizedBox(
                    height: 10,
                  ),
                  Center(
                      child: ElevatedButton(
                    onPressed: () {
                      if (_formKeys.currentState.validate()) {
                        print(userID);
                        print(userType);
                        update();
                        Navigator.pop(context);
                        Navigator.pop(context);
                      }
                    },
                    child: Text('Submit'),
                    style: ElevatedButton.styleFrom(
                        fixedSize: Size(150, 50), primary: kPrimaryColor),
                  ))
                ]),
              ),
            ],
          )),
    );
  }
}
