import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mailer/smtp_server/gmail.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyCons.dart';
import 'package:nu_ready/view/Responders/responders.dart';
import 'package:nu_ready/view/SafetyOfficer/officerCons.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:http/http.dart' as http;
import 'package:nu_ready/view/signup_screen/shared/newPass.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

class forgotPasswordPage extends StatefulWidget {
  @override
  _forgotPasswordPageState createState() => _forgotPasswordPageState();
}

class _forgotPasswordPageState extends State<forgotPasswordPage> {
  TextEditingController email = new TextEditingController();
  TextEditingController _otpController = new TextEditingController();
  GlobalKey<FormState> _formKeys = GlobalKey<FormState>();
  String userID;
  String userType;
  String emailText = "";
  String name = "";
  http.Response response;

  Future<Student> studentFindByEmail() async {
    Map data = {
      "email": email.text,
    };
    String body = json.encode(data);
    response = await http.post(
      Uri.parse('http://192.168.1.6:3000/users/findEmail'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    if (json.decode(response.body) != null) {
      StudentFetch studentFetch =
          StudentFetch.fromJson(json.decode(response.body));
      setState(() {
        userID = studentFetch.id;
        userType = 'users';
        name = "${studentFetch.fname} ${studentFetch.lname}";
      });
    }
  }

  Future<Faculty> facultyFindByEmail() async {
    Map data = {
      "email": email.text,
    };

    String body = json.encode(data);
    response = await http.post(
      Uri.parse('http://192.168.1.6:3000/faculty/findEmail'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    if (json.decode(response.body) != null) {
      FacultyFetch facultyFetch =
          FacultyFetch.fromJson(json.decode(response.body));
      setState(() {
        userID = facultyFetch.id;
        userType = 'faculty';
        name = "${facultyFetch.fname} ${facultyFetch.lname}";
      });
    }
  }

  Future<Officer> officerFindByEmail() async {
    Map data = {
      "email": email.text,
    };

    String body = json.encode(data);
    response = await http.post(
      Uri.parse('http://192.168.1.6:3000/officer/findEmail'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    if (json.decode(response.body) != null) {
      OfficerFetch officerFetch =
          OfficerFetch.fromJson(json.decode(response.body));
      setState(() {
        userID = officerFetch.id;
        userType = 'officer';
        name = "${officerFetch.fname} ${officerFetch.lname}";
      });
    }
  }

  Future<Officer> respondersFindByEmail() async {
    Map data = {
      "email": email.text,
    };

    String body = json.encode(data);
    response = await http.post(
      Uri.parse('http://192.168.1.6:3000/responders/findEmail'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );

    if (json.decode(response.body) != null) {
      RespondersFetch respondersFetch =
          RespondersFetch.fromJson(json.decode(response.body));
      setState(() {
        userID = respondersFetch.id;
        userType = 'responders';
        name = "${respondersFetch.fname} ${respondersFetch.lname}";
      });
    }
  }

  String OTP = "";
  String anotherEmail ="";
  void generateOTP() {
    int min = 100000;
    int max = 999999;
    var rng = new Random();
    var otp = min + rng.nextInt(max - min);

    OTP = otp.toString();
  }

  void sendOTP() async {

      generateOTP();
      String username = "nuready.mobile.auth2021@gmail.com";
      String password = "Nuready2021";
      final smtpServer = gmail(username, password);

      final message = Message()
        ..from = Address(username)
        ..recipients.add(email.text)
        ..subject = 'NU Ready App email verification'
        ..html =
            "<h3>Hey there ${name}!\nHere's your one-time password:</h3>\n<h1>${OTP}</h1>";

      try {
        final sendReport = await send(message, smtpServer);
        Fluttertoast.showToast(
            msg: "OTP sent please check your mail",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.blue,
            textColor: Colors.white,
            fontSize: 16.0);
        print('OTP sent');
      } on MailerException catch (e) {
        Fluttertoast.showToast(
            msg: "Error sending OTP, please try again",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.blue,
            textColor: Colors.white,
            fontSize: 16.0);
        print('OTP not sent\n' + e.toString());

  }}

  var verified = false;

  void verifyOTP() {
    print(OTP == _otpController.text);
    if (OTP == _otpController.text) {
      verified = true;
    } else {
      verified = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text('Forgot Password'),
        centerTitle: true,
        backgroundColor: kPrimaryColor,
      ),
      body:  SingleChildScrollView(
        child: SafeArea(
          minimum: EdgeInsets.all(10),
          top: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Form(
                  key: _formKeys,
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text('Email'),
                        SizedBox(
                          height: 10,
                        ),
                        TextFormField(
                            textInputAction: TextInputAction.next,
                            controller: email,
                            validator: (value) {
                            if (value.isEmpty) {
                              return "Email Can't Be Empty";
                            }
                            },
                            onChanged: (value) {
//                  student.email = value;
//                  faculty.email = value;
//                  responders.email = value;
//                  emailText = value;
                            },
                            decoration: textInputDecoration.copyWith(
                                suffixIcon: TextButton(
                                    child: Text('Send OTP'),

                                    onPressed: () {
                                      if(!(email.text.contains(RegExp("\b*@students.national-u\.edu.ph\$"))||email.text.contains(RegExp("\b*@national-u\.edu.ph\$")))){
                                        Fluttertoast.showToast(
                                            msg: "Sorry, we cant recognize this email",
                                            toastLength: Toast.LENGTH_SHORT,
                                            gravity: ToastGravity.BOTTOM,
                                            backgroundColor: Colors.red,
                                            textColor: Colors.white,
                                            fontSize: 16.0);
                                      }else {
                                        studentFindByEmail().then((value) =>
                                            facultyFindByEmail().then((value) =>
                                                officerFindByEmail().then((
                                                    value) =>
                                                    respondersFindByEmail()
                                                        .then((value) {
                                                      if (!(userID == null)) {
                                                        print('OTP: ${OTP}');
                                                        sendOTP();
                                                        print(userID);
                                                        print(userType);
                                                      }
                                                    }))));
                                        //sendOTP()
                                      }}))),
                        SizedBox(
                          height: 10,
                        ),
                        Text('OTP*', style: textStyle),
                        TextFormField(
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            controller: _otpController,
                            obscureText: false,
                            onChanged: (value) => verifyOTP(),
                            validator: (value) {
                              print(verified);
                              if (value.isEmpty&&verified==false) {
                                return 'Wrong OTP code!';
                              }
                            },
                            decoration: textInputDecoration),
                        SizedBox(
                          height: 10,
                        ),
                        Center(
                            child: ElevatedButton(
                          onPressed: () {
                            if (_formKeys.currentState.validate()) {
                              if (verified==true) {
                                Navigator.push(
                                    context,
                                    new MaterialPageRoute(
                                        builder: (context) =>
                                            newPasswordPage(userID, userType)));
                              }else{
                                Fluttertoast.showToast(
                                    msg: "Sorry, wrong otp",
                                    toastLength: Toast.LENGTH_SHORT,
                                    gravity: ToastGravity.BOTTOM,
                                    backgroundColor: Colors.red,
                                    textColor: Colors.white,
                                    fontSize: 16.0);
                              }
                            }
                          },
                          child: Text('Submit'),
                          style: ElevatedButton.styleFrom(
                              fixedSize: Size(150, 50), primary: kPrimaryColor),
                        ))
                      ]))
            ],
          ),
        ),
      ),
    );
  }
}
