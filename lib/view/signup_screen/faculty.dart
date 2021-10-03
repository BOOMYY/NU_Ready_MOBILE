import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Faculty/facultyMob.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyCons.dart';
import 'package:nu_ready/view/login_screen/login.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:http/http.dart' as http;

class facultySignUp extends StatefulWidget {
  @override
  _facultySignUpState createState() => _facultySignUpState();
}

class _facultySignUpState extends State<facultySignUp> {
  GlobalKey<FormState> _formKeys = GlobalKey<FormState>();
  final TextEditingController _pass = TextEditingController();
  final TextEditingController _confirmPass = TextEditingController();
  final TextEditingController _empID = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  FacultyFetchM faculty = FacultyFetchM();

  String OTP = "";

  //Creating otp
  void generateOTP(){
    int min = 100000;
    int max = 999999;
    var rng = new Random();
    var otp = min + rng.nextInt(max - min);

    OTP = otp.toString();
  }

  String emailText ="";
  void sendOTP() async {
    print(emailText);
    if (!emailText.contains(
        RegExp("\b*@students.national-u\.edu.ph\$")) ){
      Fluttertoast.showToast(
          msg: "Sorry, we don't recognize this email address",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.blue,
          textColor: Colors.white,
          fontSize: 16.0);
    }else{
      //Generate new otp first
      generateOTP();

      //creating the gmail server
      String username = "nureadyapp@national-u.edu.ph";
      String password = "3Xi8Z2Xvhg3p";
      final smtpServer = gmail(username,password);

      final message = Message()
        ..from = Address(username)
        ..recipients.add(faculty.email)
        ..subject = 'NU Ready App email verification'
        ..html = "<h3>Hey there ${email.text}!\nHere's your one-time password:</h3>\n<h1>${OTP}</h1>";

      try{
        final sendReport = await send(message,smtpServer);
        Fluttertoast.showToast(
            msg: "OTP sent please check your mail",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.blue,
            textColor: Colors.white,
            fontSize: 16.0);
        print('OTP sent');

      }on MailerException catch(e){
        Fluttertoast.showToast(
            msg: "Error sending OTP, please try again",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.blue,
            textColor: Colors.white,
            fontSize: 16.0);
        print('OTP not sent\n'+ e.toString());
      }
    }}

  var verified = false;

  void verifyOTP(){
    print(OTP == _otpController.text);
    if(OTP == _otpController.text){
      verified = true;
    }else{
      verified = false;
    }
  }

  Future facultySave() async {
    Map data = {
      "employeeID": faculty.employeeID,
      "email": faculty.email,
      "password": faculty.password,
    };
    String body = json.encode(data);
    http.Response response = await http.post(Uri.parse(
        'http://192.168.254.198:3000/facultyUser/signUp'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    if (response.statusCode == 201) {
      Fluttertoast.showToast(
          msg: "Sign Up Successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);

      Navigator.push(
          context, new MaterialPageRoute(builder: (context) => loginPage()));
    } else {
      Fluttertoast.showToast(
          msg: "Sign Up Failed",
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
        title: Text('Faculty Sign Up'),
        centerTitle: true,

      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Form(
            key: _formKeys,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('Email*'),
                TextFormField(
                    textInputAction: TextInputAction.next,
                    controller: email,
                    validator: (value) {
                      if (!(emailText.contains(
                          RegExp("\b*@students.national-u\.edu.ph\$")) || emailText.contains(
                          RegExp("\b*@national-u\.edu.ph\$")))){
                        return "Sorry, we don' t recognize this email address";
                      }
                    },
                    onChanged: (value) {
                      faculty.email = value;
                      emailText = value;
                    },
                    decoration: textInputDecoration.copyWith(
                        suffixIcon: TextButton(
                            child: Text('Send OTP'),
                            onPressed: () =>
                                sendOTP()


                        ))),
                Text('OTP*', style: textStyle),
                TextFormField(
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    controller: _otpController,
                    obscureText: false,
                    onChanged: (value) => verifyOTP(),
                    validator: (value) {
                      print(verified.runtimeType);
                      print(verified);
                      if (!verified || value.isEmpty) {
                        return 'Wrong OTP code!';
                      }
                    },
                    decoration: textInputDecoration),
                Text('Password*', style: textStyle),
                TextFormField(
                    textInputAction: TextInputAction.next,
                    controller: _pass,
                    obscureText: true,
                    validator: (value) {
                      if (!value.contains(RegExp(
                          r'^(?=.*\d)(?=.*[a-z])(?=.*[A-Z])[\w~@#$%^&*+=`|{}:;!.?\"()\/\\[\]-]{8,25}$'))) {
                        return 'must contain at least 8 characters\n 1 number 1 uppercase \n and lowercase letter';
                      }
                    },
                    onChanged: (value) {
                      faculty.password = value;

                    },
                    decoration: textInputDecoration),
                Text('Confirm Password*', style: textStyle),
                TextFormField(
                    textInputAction: TextInputAction.next,
                    obscureText: true,
                    controller: _confirmPass,
                    validator: (value) {
                      if (value.isEmpty) {
                        return 'Confirm password';
                      } else if (value != _pass.text) {
                        return 'Password did not match';
                      }
                    },
                    decoration: textInputDecoration),
                Text('Employee ID*', style: textStyle),
                TextFormField(
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.number,
                    controller: _empID,
                    validator: (value) {
                      if (value.isEmpty) {
                        return 'Input Employee ID';
                      }
                    },
                    onChanged: (value){
                      faculty.employeeID = value;
                    },
                    decoration: textInputDecoration),
                RaisedButton(
                    color: kPrimaryColor,
                    onPressed: () {
                      if (_formKeys.currentState.validate())
                        facultySave();
                    },
                    child: Text(
                      'Submit',
                      style: TextStyle(color: Colors.white),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: new BorderRadius.circular(4.0),
                    )),
                Padding(padding: EdgeInsets.only(bottom: 10.0))
              ],
            ),
          ),),
    ),
    );
  }
}
