import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyBottomNav.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyCons.dart';
import 'package:nu_ready/view/Faculty/widgets/home_faculty.dart';
import 'package:nu_ready/view/SafetyOfficer/officerBottomNav.dart';
import 'package:nu_ready/view/SafetyOfficer/officerCons.dart';
import 'package:nu_ready/view/SafetyOfficer/officerHome.dart';
import 'package:nu_ready/view/home/home_view.dart';
import 'package:nu_ready/view/login_screen/facultySignIn.dart';
import 'package:nu_ready/view/signup_screen/signup.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';


class loginPage extends StatefulWidget {
  @override
  _loginPageState createState() => _loginPageState();
  static final Route ='/';
}

class _loginPageState extends State<loginPage> {
  FocusNode myFocusNode = new FocusNode();
  GlobalKey<FormState> _formKeys =  GlobalKey<FormState>();
  TextEditingController _passwordController = new TextEditingController();
  bool _obscureText = true;
  Student student = Student('','',0,'','','','','');
  Faculty faculty = Faculty();
  Officer officer = Officer();
  static final Route ='/login';

  Future save() async{

      Map data ={
      "email":student.email,
      "password":student.password,
    };
      String body = json.encode(data);
      http.Response response = await http.post(Uri.parse('http://192.168.254.198:3000/users/signin'), headers: {
        'Content-Type': 'application/json; charset=utf-8'
      },
        body: body,
      );
      print(response);
      print(json.decode(response.body));

      StudentFetch studentFetch = StudentFetch.fromJson(json.decode(response.body));
      print(studentFetch.id);
      print(studentFetch.college);
      print(studentFetch.fname);
      print(studentFetch.contact);
      print(studentFetch.password);
      print(studentFetch.pwd);
      print(studentFetch.studentNo);
      print(studentFetch.email);


      if(response.body != 'null') {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString('id', studentFetch.id);
        prefs.setString('name', "${studentFetch.fname} ${studentFetch.lname}");
        prefs.setString('studentNo', studentFetch.studentNo);
        prefs.setString('sectionMo', studentFetch.college);
//        prefs.setString('adviser', studentFetch.adviser);
       Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (BuildContext context){
          return HomePage();
        },), (route)=>false);
    }
  }
  Future saves() async{

    Map data ={
      "email":faculty.email,
      "password":faculty.password,
    };


    String body = json.encode(data);
    http.Response response = await http.post(Uri.parse('http://192.168.254.198:3000/faculty/signin'),headers:{
      'Content-Type':'application/json; charset=utf-8'
    },
      body:body,
    );
    print(json.decode(response.body));
    FacultyFetch facultyFetch = FacultyFetch.fromJson(json.decode(response.body));
    print(facultyFetch.id);
    print(facultyFetch.fname);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('ids', facultyFetch.id);
    prefs.setString('fullname', "${facultyFetch.fname} ${facultyFetch.lname}");
    prefs.setString('empID', facultyFetch.employeeID);
    if(response.body != 'null')
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (BuildContext context){
        return facultyHomePage();
      },), (route)=>false);

  }
  Future officerSave() async{

    Map data ={
      "email":officer.email,
      "password":officer.password,
    };


    String body = json.encode(data);
    http.Response response = await http.post(Uri.parse('http://192.168.254.198:3000/officer/signin'),headers:{
      'Content-Type':'application/json; charset=utf-8'
    },
      body:body,
    );
    print(json.decode(response.body));
    OfficerFetch officerFetch = OfficerFetch.fromJson(json.decode(response.body));
    print(officerFetch.id);
    print(officerFetch.fname);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('officerID', officerFetch.id);
    prefs.setString('fullname', "${officerFetch.fname} ${officerFetch.lname}");
    prefs.setString('empID', officerFetch.employeeID);
    if(response.body != 'null')
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (BuildContext context){
        return officerHomePage();
      },), (route)=>false);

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

  void validateAndSave() {
    final FormState form = _formKeys.currentState;
    if (form.validate()) {
      print('Form is valid');
    } else {
      print('Form is invalid');
    }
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
            child: Container(
              height: height_var,
              width:double.infinity,
              margin: EdgeInsets.only(left: 10, right: 10),
              padding: EdgeInsets.symmetric(vertical: 40),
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
                                child: Image.asset("assets/icons/mainLogo.png"),
                                height: 300,
                                width: 300,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: height_var/30,
                          ),
                          Container(
                            child: Text('NU-Ready',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                            )
                          ),
                          Center(
                            child: Form(
                              key: _formKeys,
                              child: Column(
                                children: <Widget>[
                                  SizedBox(
                                    height: height_var/20,
                                  ),
                                  Container(
                                    width: width_var/1.2,
                                    child: TextFormField(
                                      decoration: InputDecoration(
                                        labelText: 'Email',
                                        filled: true,
                                        prefixIcon: new Icon(Icons.person,color: Colors.black,),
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
                                      validator: (value) =>
                                      value.isEmpty ? 'INVALID EMAIL' : null,
                                      // onSaved: (value) => _password = value,
                                    ),
                                  ),
                                SizedBox(
                                height: width_var/15,
                              ),
                                  Container(
                                    width: width_var/1.2,
                                    child: TextFormField(
                                      decoration: InputDecoration(
                                          labelText: 'Password',
                                          filled: true,
                                          prefixIcon: new Icon(Icons.lock, color: Colors.black,),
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
                                      validator: (value) =>
                                      value.isEmpty ? 'INVALID PASSWORD' : null,
                                      // onSaved: (value) => _password = value,
                                    ),

                                  ),
                                  SizedBox(
                                    height: height_var/30,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 10),
                                    child: Container(
                                      padding: EdgeInsets.only(top: 3, left: 3),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: MaterialButton(
                                        minWidth: width_var/1.2,
                                        height: height_var/13,
                                        onPressed: (){
                                          validateAndSave();
                                          save();
                                          saves();
                                          officerSave();
//                TODO: Dito lalagay yung code hahaha
                                        },
                                        color: appBar,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10)
                                        ),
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
                                  Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            new MaterialPageRoute(
                                                builder: (context) => new facultySignIn()));
//                                    TODO: CODE ULET
                                      },
                                      child: Text(" Sign in as Faculty.",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF2353FF),
                                            fontSize: 14,
                                          )),
                                    ),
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
                                                builder: (context) => new SignupPage()));
//                                    TODO: CODE ULET
                                      },
                                      child: Text(" Sign up here.",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF2353FF),
                                            fontSize: 14,
                                          )),
                                    ),
                                      ],
                                    ),
                                  )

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
            ),
          ),
        ),
      ),
    );
  }
}
