import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/home/home_view.dart';
import 'package:nu_ready/view/signup_screen/signup.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';


class loginPage extends StatefulWidget {
  @override
  _loginPageState createState() => _loginPageState();
}

class _loginPageState extends State<loginPage> {
  FocusNode myFocusNode = new FocusNode();
  TextEditingController _passwordController = new TextEditingController();

  bool _obscureText = true;

  Student student = Student();



  Future save() async{

    Map data ={
      "email":student.email,
      "password":student.password,
    };


    String body = json.encode(data);
    http.Response response = await http.post('http://192.168.254.198:4000/users/signin',headers:{
      'Content-Type':'application/json; charset=utf-8'
    },
      body:body,
    );
    print(json.decode(response.body));
    StudentFetch studentFetch = StudentFetch.fromJson(json.decode(response.body));
    print(studentFetch.id);
    print(studentFetch.section);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('id', studentFetch.id);
    prefs.setString('name', "${studentFetch.fname} ${studentFetch.lname}");
    prefs.setString('studentNo', studentFetch.studentNo);
    prefs.setString('sectionMo', studentFetch.section);
    print(studentFetch.section);
    if(response.body != 'null')
    Navigator.push(context, new MaterialPageRoute(builder: (context) =>  HomePage()));

  }


  void successfulToast() {
    Fluttertoast.showToast(
        msg: "Sign UP Successfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.green,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  @override
  Widget build(BuildContext context) {
    double height_var = MediaQuery.of(context).size.height;
    double width_var = MediaQuery.of(context).size.width;
    return Container(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          resizeToAvoidBottomInset: false,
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
                                        });
                                      },
                                      validator: (value) {
                                        if (value.isEmpty) {
                                          return 'Incorrect Email';
                                        }
                                        return null;
                                        }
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
                                        });
                                      },
                                      validator: (value) {
                                        if (value.isEmpty) {
                                          return 'Incorrect Password';
                                        }
                                        return null;
                                      },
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
                                          save();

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
                                    padding: const EdgeInsets.all(16.0),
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
