import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyBottomNav.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyCons.dart';
import 'package:nu_ready/view/Responders/responders.dart';
import 'package:nu_ready/view/Responders/respondersBottomNav.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/SafetyOfficer/officerBottomNav.dart';
import 'package:nu_ready/view/SafetyOfficer/officerCons.dart';
import 'package:nu_ready/view/home/home_view.dart';
import 'package:nu_ready/view/signup_screen/faculty.dart';
import 'package:nu_ready/view/signup_screen/signup.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../constanst.dart';
import 'forgotPassword.dart';

class loginPage extends StatefulWidget {
  @override
  _loginPageState createState() => _loginPageState();
  static final Route = '/';
}

class _loginPageState extends State<loginPage> {
  FocusNode myFocusNode = new FocusNode();
  GlobalKey<FormState> _formKeys = GlobalKey<FormState>();
  TextEditingController _passwordController = new TextEditingController();
  Student student = Student('', '', 0, '', '', '', '', '', '', '');
  Faculty faculty = Faculty();
  Officer officer = Officer();
  Responders responders = Responders();
  static final Route = '/login';
  http.Response response;

  Future<Student> save() async {
    try{
    Map data = {
      "email": student.email,
      "password": student.password,
    };
    String body = json.encode(data);
    final response = await http.post(
      Uri.parse('${usersList}signin'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response);
    print(response.statusCode);
    print(json.decode(response.body));
    if (json.decode(response.body) != null && response.statusCode == 200) {
      StudentFetch studentFetch =
          StudentFetch.fromJson(json.decode(response.body));
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString('id', studentFetch.id);
      prefs.setString('name', "${studentFetch.fname} ${studentFetch.lname}");
      prefs.setString('studentNo', studentFetch.studentNo);
      prefs.setString('sectionMo', studentFetch.section);
      prefs.setString('college', studentFetch.college);
      prefs.setString('imahe', studentFetch.img);
      prefs.setInt('contact', studentFetch.contact);
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
        builder: (BuildContext context) {
          return HomePage();
        },
      ), (route) => false);
    } }catch(e){
      saves();
    }
  }

  Future<void> _showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sign in'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListBody(
                  children: const <Widget>[
//                    Icon(Icons.email,size: 24.0,),
                    SizedBox(
                      height: 10.0,
                    ),
                    Text('Are you sure you want to sign in?'),
                  ],
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Sign in'),
              onPressed: () {
                save();
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<Faculty> saves() async {
    try {
      Map data = {
        "email": faculty.email,
        "password": faculty.password,
      };
      print("dito faculty");
      String body = json.encode(data);
      response = await http.post(
        Uri.parse('${facultyList}signinn'),
        headers: {'Content-Type': 'application/json; charset=utf-8'},
        body: body,
      );
      print(response);
      print(response.statusCode);
      print(json.decode(response.body));
      if (json.decode(response.body) != null && response.statusCode == 200) {
        FacultyFetch facultyFetch =
            FacultyFetch.fromJson(json.decode(response.body));
        print(facultyFetch.id);
        print(facultyFetch.fname);
        print(facultyFetch.lname);
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString('ids', facultyFetch.id);
        prefs.setString(
            'fullname', "${facultyFetch.fname} ${facultyFetch.lname}");
        prefs.setString('empID', facultyFetch.employeeID);
        prefs.setString('college', facultyFetch.college);
        prefs.setString('imahe', facultyFetch.img);
        prefs.setInt('contact', facultyFetch.contact);
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
          builder: (BuildContext context) {
            return facultyHomePage();
          },
        ), (route) => false);
      }else{
        officerSave();
      }
    } catch (e) {
      officerSave();
    }
  }

  Future<Officer> officerSave() async {
    try{
    Map data = {
      "email": officer.email,
      "password": officer.password,
    };
    String body = json.encode(data);
    response = await http.post(
      Uri.parse('${officerList}signin'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(json.decode(response.body));
    if (json.decode(response.body) != null && response.statusCode == 200) {
      OfficerFetch officerFetch =
          OfficerFetch.fromJson(json.decode(response.body));
      print(officerFetch.id);
      print(officerFetch.fname);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString('officerID', officerFetch.id);
      prefs.setString(
          'fullname', "${officerFetch.fname} ${officerFetch.lname}");
      prefs.setString('empID', officerFetch.employeeID);
      prefs.setInt('contact', officerFetch.contact);
      prefs.setString('college', officerFetch.college);
      prefs.setString('imahe', officerFetch.img);
      prefs.setString('password',officer.password);
      prefs.setString('email',officerFetch.email);

      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
        builder: (BuildContext context) {
          return officerHomePage();
        },
      ), (route) => false);
    }}catch(e){
      respondersSave();
    }
  }

  Future<Officer> respondersSave() async {
    try{
    Map data = {
      "email": officer.email,
      "password": officer.password,
    };

    String body = json.encode(data);
    response = await http.post(
      Uri.parse('${respondersList}/signin'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.statusCode);
    print(response);
    print(json.decode(response.body));
    print("DITO BOSS");
    if (json.decode(response.body) != null && response.statusCode == 200) {
      RespondersFetch respondersFetch =
          RespondersFetch.fromJson(json.decode(response.body));
      print(respondersFetch.id);
      print(respondersFetch.fname);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString('respondersID', respondersFetch.id);
      prefs.setString(
          'fullname', "${respondersFetch.fname} ${respondersFetch.lname}");
      prefs.setString('empID', respondersFetch.employeeID);
      prefs.setInt('contact', respondersFetch.contact);
      prefs.setString('college', respondersFetch.college);
      prefs.setString('imahe', respondersFetch.img);
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
        builder: (BuildContext context) {
          return respondersHomePage();
        },
      ), (route) => false);
    } else {
      _passwordController.clear();
      Fluttertoast.showToast(
          msg: "Sign in Failed!",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }}catch(e){
      Fluttertoast.showToast(
          msg: "Sign in Failed!",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }

  void successfulToast() {
    Fluttertoast.showToast(
        msg: "Sign up Successfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.green,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  bool _obscureText = true;

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    double height_var = MediaQuery.of(context).size.height;
    double width_var = MediaQuery.of(context).size.width;
    return Container(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: Colors.white,
          appBar: AppBar(
            elevation: 0,
            brightness: Brightness.light,
            backgroundColor: Colors.white,
//    TODO:  pwede pa maglagay ng any button or any design if kailangan hehehez
          ),
          body: SingleChildScrollView(
//            child: Container(
//              height: height_var,
//              width: double.infinity,
//              margin: EdgeInsets.only(left: 10, right: 10),
//              padding: EdgeInsets.symmetric(vertical: 40),
            child: Column(
              children: <Widget>[
                Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
//        TODO: LOGO NG APP NATEN DITO SIYA SA CONTAINER
                        Container(
                          height: MediaQuery.of(context).size.height / 5,
                          child: Center(
                            child: Container(
//                                TODO: EXAMPLE LANG YUNG LOGO DITO GALING SA NETWORK
                              child:
                                  Image.asset("assets/icons/circle_logo.png"),
                              height: 250.0,
                              width: 250.0,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: height_var / 30,
                        ),
                        Container(
                            child: Text(
                          'NU-Ready',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Comfortaa',
                          ),
                        )),
                        Center(
                          child: Form(
                            key: _formKeys,
                            child: Column(
                              children: <Widget>[
                                SizedBox(
                                  height: height_var / 20,
                                ),
                                Container(
//                                    width: width_var / 1.2,
                                  width: 300.0,
                                  child: TextFormField(
                                    decoration: InputDecoration(
                                      labelText: 'Email',
                                      filled: true,
                                      prefixIcon: new Icon(
                                        Icons.person,
                                        color: Colors.black,
                                      ),
                                      labelStyle: TextStyle(
                                          color: myFocusNode.hasFocus
                                              ? Colors.blue
                                              : Colors.black),
                                      contentPadding: EdgeInsets.symmetric(
                                          vertical: 0, horizontal: 10),
                                      enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          borderSide: BorderSide(
                                              color: Colors.grey[400])),
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          borderSide: BorderSide(
                                              color: Colors.grey[400])),
                                    ),
                                    keyboardType: TextInputType.emailAddress,
                                    onChanged: (val) {
                                      setState(() {
                                        student.email = val;
                                        faculty.email = val;
                                        officer.email = val;
                                      });
                                    },
                                    validator: (value) {
                                      if (!(value.contains(RegExp(
                                              "\b*@students.national-u\.edu.ph\$")) ||
                                          value.contains(RegExp(
                                              "\b*@national-u\.edu.ph\$")))) {
                                        return "Invalid email or password";
                                      }
                                    },
                                    // onSaved: (value) => _password = value,
                                  ),
                                ),
                                SizedBox(
                                  height: width_var / 15,
                                ),
                                Container(
//                                    width: width_var / 1.2,
                                  width: 300.0,
                                  child: TextFormField(
                                      decoration: InputDecoration(
                                        labelText: 'Password',
                                        filled: true,
                                        suffixIcon: IconButton(
                                          onPressed: () {
                                            _toggle();
                                          },
                                          icon: Icon(Icons.remove_red_eye),
                                          color: Colors.black,
                                        ),
                                        prefixIcon: new Icon(
                                          Icons.lock,
                                          color: Colors.black,
                                        ),
                                        labelStyle: TextStyle(
                                            color: myFocusNode.hasFocus
                                                ? Colors.blue
                                                : Colors.black),
                                        contentPadding: EdgeInsets.symmetric(
                                            vertical: 0, horizontal: 10),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            borderSide: BorderSide(
                                                color: Colors.grey[400])),
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            borderSide: BorderSide(
                                                color: Colors.grey[400])),
                                      ),
                                      obscureText: _obscureText,
                                      controller: _passwordController,
                                      onChanged: (val) {
                                        setState(() {
                                          student.password = val;
                                          faculty.password = val;
                                          officer.password = val;
                                        });
                                      },
                                      validator: (value) {
                                        if (!value.contains(RegExp(
                                            r'^(?=.*\d)(?=.*[a-z])(?=.*[A-Z])[\w~@#$%^&*+=`|{}:;!.?\"()\/\\[\]-]{8,25}$'))) {
                                          return 'Invalid email or password';
                                        }
                                      }
                                      // onSaved: (value) => _password = value,
                                      ),
                                ),
                                SizedBox(
                                  height: height_var / 70,
                                ),
                                TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                          context,
                                          new MaterialPageRoute(
                                            builder: (context) =>
                                                forgotPasswordPage(),
                                          ));
                                    },
                                    child: Text(
                                      'Forgot Password?',
                                      style: TextStyle(
                                        color: Color(0xFF2353FF),
                                      ),
                                    )),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  child: Container(
                                    padding: EdgeInsets.only(top: 3, left: 3),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: MaterialButton(
                                      minWidth: 300.0,
//                                        minWidth: width_var / 1.2,
                                      height: 50.0,
                                      onPressed: () {
                                        if (_formKeys.currentState.validate()) {
                                          _showMyDialog();
                                        }
//                                          }  saves();
//                                            officerSave();
//                TODO: Dito lalagay yung code hahaha
                                      },
                                      color: appBar,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      child: Text(
                                        'Login',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      Text(
                                        "Don't have an account?",
                                        style: TextStyle(
                                          color: Color(0xFF8A8A8A),
                                          fontSize: 14,
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              new MaterialPageRoute(
                                                  builder: (context) =>
                                                      new SignupPage()));
//                                    TODO: CODE ULET
                                        },
                                        child: Text(" Sign up here.",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF2353FF),
                                              fontSize: 14,
                                            )),
                                      ),

//                                        InkWell(
//                                          onTap: () {
//                                            Navigator.push(
//                                                context,
//                                                new MaterialPageRoute(
//                                                    builder: (context) =>
//                                                    new facultySignUp()));
////                                    TODO: CODE ULET
//                                          },
//                                          child: Text(" Sign up as faculty.",
//                                              style: TextStyle(
//                                                fontWeight: FontWeight.w600,
//                                                color: Color(0xFF2353FF),
//                                                fontSize: 14,
//                                              )),
//                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                )
              ],
            ),
//            ),
          ),
        ),
      ),
    );
  }
}
