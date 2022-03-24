import 'dart:async';
import 'dart:math';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyCons.dart';
import 'package:nu_ready/view/Responders/responders.dart';
import 'package:nu_ready/view/SafetyOfficer/officerCons.dart';
import 'package:nu_ready/view/login_screen/login.dart';
import 'package:nu_ready/view/signup_screen/termsAndCondition.dart';
import '../constanst.dart';
import 'shared/constants.dart';
import './student.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool agree = false;
  final List<GlobalKey<FormState>> _formKey = [
    GlobalKey<FormState>(),
    GlobalKey<FormState>(),
    GlobalKey<FormState>(),
    GlobalKey<FormState>()
  ];

  Timer _timer;
  int _start = 120;
  bool _isOTPButtonDisabled = false;

  void startTimer() {
    //generate OTP
    generateOTP();
    print(OTP);

    const oneSec = const Duration(seconds: 1);
    _timer = new Timer.periodic(
      oneSec,
          (Timer timer) {
        if (_start == 0) {
          setState(() {
            OTP ='';
            verified = false;
            _isOTPButtonDisabled =false;
            sendOTPString = 'Send OTP';
            timer.cancel();
            _start = 120;
            print('OTP: '+ OTP);
          });
        } else {
          setState(() {
            _isOTPButtonDisabled =true;
            _start--;
            sendOTPString = _start.toString();
          });
        }
        print(_start);
      },
    );
  }

  @override
  void dispose() {
    setState((){
    OTP ='';
    verified = false;
    });
    _timer.cancel();
    super.dispose();
  }


  bool checkBoxValue = false;
  int _currentStep = 0;
  GlobalKey<FormState> _formKeys = GlobalKey<FormState>();
  String _contButton = 'Continue';
  Student student = Student('', '', 0, '', '', '', '', '', '', '');
  Faculty faculty = Faculty();
  Responders responders = Responders();
  final TextEditingController _pass = TextEditingController();
  final TextEditingController _confirmPass = TextEditingController();
  final TextEditingController fname = TextEditingController();
  final TextEditingController lname = TextEditingController();
  final TextEditingController contactNo = TextEditingController();
  final TextEditingController studentNo = TextEditingController();
  final TextEditingController facultyNo = TextEditingController();
  final TextEditingController section = TextEditingController();
  final TextEditingController college = TextEditingController();
  final TextEditingController adviser = TextEditingController();
  final TextEditingController email = TextEditingController();
  String _pwd;
  String selectedCollege;
  String selectedUsers;
  String selectedDepartment;
  String base64Image = "";
  String imgString = null;
  String _pickedimage ='assets/images/unknown.png';
  String sendOTPString = 'Send OTP';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await showDialog<String>(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) => WillPopScope(
          onWillPop: () async => false,
          child: new AlertDialog(
            insetPadding: EdgeInsets.symmetric(horizontal: 25,vertical: 20),
            title: new Text("Privacy Notice"),
            content: new termsCondition(),
            actions: <Widget>[
              Row(
                children: <Widget>[
                  checkboxWidget(),
                  Flexible(
                    child: Text(
                      'I Accept NU Ready Terms and Condition',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                ],
              ),
              new FlatButton(
                child: new Text("OK"),
                onPressed: () {
                  if (agree == true) {
                    Navigator.of(context).pop();
                  }else{
                    Fluttertoast.showToast(
                        msg: "Please Accept Terms and Conditions",
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.BOTTOM,
                        backgroundColor: Colors.red,
                        textColor: Colors.white,
                        fontSize: 16.0);
                  }
                },
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget checkboxWidget() {
    return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
      return Checkbox(
        value: agree,
        activeColor: Colors.blue,
        onChanged: (bool value) {
          setState(() {
            agree = value;
          });
        },
      );
    });
  }



  Future save() async {
    try{
      Map data = {
        "fname": student.fname,
        "lname": student.lname,
        "contact": student.contact.toString(),
        "studentNo": student.studentNo,
        "section": student.section,
        "college": student.college,
        "email": student.email,
        "password": student.password,
        "pwd": student.pwd,
        "img": img(),
      };
      String body = json.encode(data);
      http.Response response = await http.post(
        Uri.parse('${usersList}signup'),
        headers: {'Content-Type': 'application/json; charset=utf-8'},
        body: body,
      );
      print(response.body);
      print(response.statusCode);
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
      }else{
        Fluttertoast.showToast(
            msg: "Sign Up Failed",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0);
      }
    }catch(e){
      print(e);
      Fluttertoast.showToast(
          msg: e.toString(),
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }

  }

  Future facultySave() async {
    try{
      Map data = {
        "employeeID": faculty.employeeID,
        "role":'Faculty',
        "fname": faculty.fname,
        "lname": faculty.lname,
        "college": faculty.college,
        "email": faculty.email,
        "password": faculty.password,
        "status": faculty.status = 'Verified',
        "contact": faculty.contact,
        "img": img(),
        "pwd": faculty.pwd,
      };
      String body = json.encode(data);
      http.Response response = await http.post(
        Uri.parse('${facultyList}signupmob'),
        headers: {'Content-Type': 'application/json; charset=utf-8'},
        body: body,
      );
      print(response.body);
      print(response.statusCode);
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
    }catch(e){
      Fluttertoast.showToast(
          msg: e.toString(),
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }

  }

  Future respondersSave() async {
    try{
      Map data = {
        "employeeID": responders.employeeID,
        "fname": responders.fname,
        "lname": responders.lname,
        "email": responders.email,
        "password": responders.password,
        "status": responders.status = 'Verified',
        "contact": responders.contact,
        "img": img(),
        "college": selectedDepartment,
        "pwd": _pwd,
      };
      String body = json.encode(data);
      http.Response response = await http.post(
        Uri.parse('${respondersList}signupmob'),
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
    }catch(e){
      Fluttertoast.showToast(
          msg: e.toString(),
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }

  }

  Widget responderDropDown() {
    return DropdownButtonFormField(
      isExpanded: true,
      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: true,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(
            const Radius.circular(4.0),
          ),
        ),
      ),
      value: selectedDepartment,
      onChanged: (String newValue) {
        setState(() {
          selectedDepartment = newValue;
        });
      },
      validator: (String value) {
        if (value == null) {
          return 'Select Department!';
        }
      },
      items: <String>[
        'Accounting Office',
        'University Registrar',
        'Information Services',
        'Quality Management Office',
        'HR Office',
        'Corporate Communications',
        'Athletics Office',
        'Health Services',
        'Campus Management',
        'Security',
        'Motorpool',
        'NU RaIN',
        'CGS',
        'Community Extension',
        'Learning Resource Center',
        'ITRO',
        'External Linkage Office'
      ].map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value,overflow: TextOverflow.ellipsis,maxLines: 3),
        );
      }).toList(),
    );
  }

  Widget studentNO() {
    return Column(
      children: <Widget>[
        Text("Section"),
        TextFormField(
            textInputAction: TextInputAction.next,
            controller: section,
            validator: (String value) {
              if (value.isEmpty) {
                return 'Invalid input of section';
              }
            },
            onChanged: (value) {
              student.section = value;
            },
            decoration: textInputDecoration),
        Text('Student No*'),
        TextFormField(
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.number,
            controller: studentNo,
            validator: (String value) {
              if (value.isEmpty) {
                return 'Invalid student number';
              }
            },
            onChanged: (value) {
              student.studentNo = value;
            },
            decoration: textInputDecoration),
      ],
    );
  }

  Widget respondersID() {
    return Column(
      children: <Widget>[
        Align(
          alignment: Alignment.centerLeft,
          child: Text('Employee or Faculty ID'),
        ),
        TextFormField(
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.number,
            controller: facultyNo,
            validator: (String value) {
              if (value.isEmpty) {
                return 'Invalid faculty number';
              }
            },
            onChanged: (value) {
              responders.employeeID = value;
            },
            decoration: textInputDecoration),
      ],
    );
  }

  Widget facultyID() {
    return Column(
      children: <Widget>[
        Align(
        alignment: Alignment.centerLeft,
          child: Text('Employee or Faculty ID'),
    ),
        TextFormField(
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.number,
            controller: facultyNo,
            validator: (String value) {
              if (value.isEmpty) {
                return 'Invalid faculty number';
              }
            },
            onChanged: (value) {
              faculty.employeeID = value;
            },
            decoration: textInputDecoration),
      ],
    );
  }

  Widget _buildPWDType() {
    return new Theme(
      data: Theme.of(context).copyWith(
        canvasColor: Colors.white,
      ),
      child: Column(
        children: <Widget>[
          Align(
              alignment: Alignment.centerLeft,
          child: Text('Person with disabilities?'),
      ),
          DropdownButtonFormField(
            decoration: textInputDecoration,
            value: _pwd,
            onChanged: (String newValue) {
              setState(() {
                _pwd = newValue;
                student.pwd = newValue;
                faculty.pwd = newValue;
              });
            },
            onSaved: (String value) {
              _pwd = value;
              student.pwd = value;
              faculty.pwd = value;
            },
            validator: (String value) {
              if (value == null) {
                return 'Please select';
              }
            },
            items: <String>['YES', 'NO']
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(
                  value,
                  style: TextStyle(color: Colors.black),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget terms() {
    return FormField<bool>(
      builder: (state) {
        return Column(
          children: <Widget>[
            Row(
              children: <Widget>[
                Checkbox(
                    value: checkBoxValue,
                    onChanged: (value) {
                      setState(() {
//save checkbox value to variable that store terms and notify form that state changed
                        checkBoxValue = value;
                        state.didChange(value);
                      });
                    }),
                Text('I agreee to the NU Ready '),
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
//display error in matching theme
            Text(
              state.errorText ?? '',
              style: TextStyle(
                color: Theme.of(context).errorColor,
              ),
            )
          ],
        );
      },
//output from validation will be displayed in state.errorText (above)
      validator: (value) {
        if (!checkBoxValue) {
          return 'You need to accept terms and agreement';
        } else {
          return null;
        }
      },
    );
  }

  final TextEditingController _otpController = TextEditingController();

  String OTP = "";

  //Creating otp
  void generateOTP() {
    int min = 100000;
    int max = 999999;
    var rng = new Random();
    var otp = min + rng.nextInt(max - min);

    OTP = otp.toString();
  }

  String emailText = "";
  void sendOTP() async {
    print(emailText);
    if (selectedUsers == 'Student') {
      if (!emailText.contains(RegExp("\b*@students.national-u\.edu.ph\$"))) {
        Fluttertoast.showToast(
            msg: "Sorry, we don't recognize this email address",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.blue,
            textColor: Colors.white,
            fontSize: 16.0);
      } else {
        //Generate new otp first and Start OTP timer validity
        startTimer();

        //creating the gmail server
        String username = "nuready.mobile.auth2021@gmail.com";
        String password = "Nuready2021";
        final smtpServer = gmail(username, password);

        final message = Message()
          ..from = Address(username)
          ..recipients.add(student.email)
          ..subject = 'NU Ready App email verification'
          ..html =
              "<h3>Hey there ${fname.text}!\nHere's your one-time password:</h3>\n<h1>${OTP}</h1>";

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
        }
      }
    } else if (!emailText.contains(RegExp("\b*@national-u\.edu.ph\$"))) {
      Fluttertoast.showToast(
          msg: "Sorry, we don't recognize this email address",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.blue,
          textColor: Colors.white,
          fontSize: 16.0);
    } else {
      //Generate new otp first and Start OTP timer validity
      startTimer();

      //creating the gmail server
      String username = "nuready.mobile.auth2021@gmail.com";
      String password = "Nuready2021";
      final smtpServer = gmail(username, password);

      final message = Message()
        ..from = Address(username)
        ..recipients.add(student.email)
        ..subject = 'NU Ready App email verification'
        ..html =
            "<h3>Hey there ${fname.text}!\nHere's your one-time password:</h3>\n<h1>${OTP}</h1>";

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
      }
    }
  }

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
    return new Scaffold(
      backgroundColor: Color(0xFFF9BBBFC),
      appBar: AppBar(
        backgroundColor: Color(0xFFF9BBBFC),
        toolbarHeight: 50,
        title: Text('Create an Account',
            style: textStyle.copyWith(
              fontSize: 26.0,
              fontWeight: FontWeight.bold,
              color: kPrimaryColor,
            )),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(

        child: Container(
          child: Column(
          children: <Widget>[
            Theme(
              data: ThemeData(
                primaryColor: kPrimaryColor,
                buttonTheme: ButtonThemeData(
                  height: 50,
                  minWidth: 258,
                ),
              ),
              child: Container(
                margin: const EdgeInsets.only(right: 0.0),
                child: Form(
                  key: _formKeys,
                  child: Stepper(
                      physics: ClampingScrollPhysics(),
                    steps: _signupSteps(),
                    currentStep: this._currentStep,
                    onStepTapped: (step) {
                      if (step < _currentStep) {
                        setState(() {
                          _currentStep = step;
                        });
                      }
                    },
                    onStepContinue: () {
                      setState(() {
                        if (this._currentStep == 2) {
                          _contButton = 'Finish';
                          this._currentStep = this._currentStep + 1;
                        } else if (this._currentStep <
                            this._signupSteps().length - 1) {
                          _contButton = 'Continue';
                          this._currentStep = this._currentStep + 1;
                          print(this._currentStep);
                        } else {
                          if (selectedUsers == 'Student') {
                            showDialog<void>(
                              context: context,
                              barrierDismissible:
                                  false, // user must tap button!
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: const Text('Sign up'),
                                  content: SingleChildScrollView(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        ListBody(
                                          children: const <Widget>[
//                    Icon(Icons.email,size: 24.0,),
                                            SizedBox(
                                              height: 10.0,
                                            ),
                                            Text(
                                                'Are you sure you want to sign up?'),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  actions: <Widget>[
                                    TextButton(
                                      child: const Text('Sign up'),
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
                          } else if (selectedUsers == 'Faculty') {
                            showDialog<void>(
                              context: context,
                              barrierDismissible:
                                  false, // user must tap button!
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: const Text('Sign up'),
                                  content: SingleChildScrollView(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        ListBody(
                                          children: const <Widget>[
//                    Icon(Icons.email,size: 24.0,),
                                            SizedBox(
                                              height: 10.0,
                                            ),
                                            Text(
                                                'Are you sure you want to sign up?'),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  actions: <Widget>[
                                    TextButton(
                                      child: const Text('Sign up'),
                                      onPressed: () {
                                        facultySave();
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
                            print("ANDITO AKO");
                          } else if(selectedUsers=='Responder'){
                            showDialog<void>(
                              context: context,
                              barrierDismissible:
                                  false, // user must tap button!
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: const Text('Sign up'),
                                  content: SingleChildScrollView(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        ListBody(
                                          children: const <Widget>[
//                    Icon(Icons.email,size: 24.0,),
                                            SizedBox(
                                              height: 10.0,
                                            ),
                                            Text(
                                                'Are you sure you want to sign up?'),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  actions: <Widget>[
                                    TextButton(
                                      child: const Text('Sign up'),
                                      onPressed: () {
                                        respondersSave();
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
                        }
                      });
                    },
                    controlsBuilder: (BuildContext context,
                        {VoidCallback onStepContinue,
                        VoidCallback onStepCancel}) {
                      return Row(
                        children: <Widget>[
                          Expanded(
                            child: RaisedButton(
                                color: kPrimaryColor,
                                onPressed: () {
                                  if (_formKey[_currentStep]
                                      .currentState
                                      .validate()) onStepContinue();
                                },
                                child: Text(
                                  _contButton,
                                  style: TextStyle(color: Colors.white),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: new BorderRadius.circular(4.0),
                                )),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
//            Padding(padding: EdgeInsets.only(top: 125.0)),
                new RichText(
                  textAlign: TextAlign.end,
                  text: TextSpan(children: <TextSpan>[
                    new TextSpan(
                        text: "Already have an account?",
                        style: TextStyle(color: Colors.black)),
                    new TextSpan(
                        text: " Sign in",
                        style: TextStyle(color: kPrimaryColor),
                        recognizer: new TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                                context,
                                new MaterialPageRoute(
                                    builder: (context) => loginPage()));
                          }),
                  ]),
                ),
              ],
            )
          ],
      ),
        ),)
    );
  }

  List<Step> _signupSteps() {
    List<Step> _steps = [
      Step(
        title: Text('Personal', style: textStyle),
        content: Form(
          key: _formKey[0],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('User Type*'),
              SizedBox(
                child: DropdownButtonFormField(
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    filled: true,
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 10.0, horizontal: 10.0),
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: const BorderRadius.all(
                        const Radius.circular(4.0),
                      ),
                    ),
                  ),
                  value: selectedUsers,
                  onChanged: (String newValue) {
                    setState(() {
                      selectedUsers = newValue;
                      email.clear();
                      _pass.clear();
                      fname.clear();
                      lname.clear();
                      section.clear();
                      _confirmPass.clear();
                      contactNo.clear();
                      college.clear();
                      contactNo.clear();
                      studentNo.clear();
                      _otpController.clear();

//                      student.college = newValue;
                    });
                  },
                  onSaved: (String value) {
//                    selectedCollege = value;
                  },
                  validator: (String value) {
                    if (value == null) {
                      return 'Select User Type!';
                    }
                  },
                  items: <String>['Student', 'Faculty', 'Responder']
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
              Text('First name*', style: textStyle),
              TextFormField(
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp('[a-zA-Z. ]')),
                ],
                textInputAction: TextInputAction.next,
                textCapitalization: TextCapitalization.words,
                controller: fname,
                validator: (String value) {
                  if (value.isEmpty) {
                    return 'Invalid input of first name';
                  }
                  return null;
                },
                onChanged: (value) {
                  student.fname = value;
                  faculty.fname = value;
                  responders.fname = value;
                },
                decoration: textInputDecoration,
                
              ),
              Text('Last name*', style: textStyle),
              TextFormField(
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp('[a-zA-Z. ]')),
                  ],
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.words,
                  controller: lname,
                  validator: (String value) {
                    if (value.isEmpty) {
                      return 'Invalid input of last name';
                    }
                  },
                  onChanged: (value) {
                    student.lname = value;
                    faculty.lname = value;
                    responders.lname = value;
                  },
                  decoration: textInputDecoration),
              Text('Contact Nos.*', style: textStyle),
              TextFormField(
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.words,
                  keyboardType: TextInputType.number,
                  controller: contactNo,
                  validator: (value) {
                    if (value.length != 11) {
                      return 'Invalid input of contact number. \n Must contain 11 numbers only';
                    }
                  },
                  onChanged: (value) {
                    student.contact = num.tryParse(value);
                    faculty.contact = num.tryParse(value);
                    responders.contact = num.tryParse(value);
                  },
                  decoration: textInputDecoration),
              Padding(padding: EdgeInsets.only(bottom: 10.0)),
            ],
          ),
        ),
        isActive: _currentStep >= 0,
      ),
      Step(
        title: Text('School', style: textStyle),
        content: Form(
          key: _formKey[1],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              selectedUsers == 'Student' ? studentNO() : selectedUsers == "Faculty"?facultyID():respondersID(),
              selectedUsers != 'Responder'
                  ? Center(
                      child: Text(
                      'College Department'
                      '*',
                      style: textStyle))
                  : Center(
                      child: Text(
                        "SELECT DEPARTMENT *",
                        style: textStyle,
                      ),
                    ),
                    selectedUsers != 'Responder'
                  ? SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: DropdownButtonFormField(
                        isExpanded: true,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 10.0, horizontal: 10.0),
                          isDense: true,
                          border: OutlineInputBorder(
                            borderRadius: const BorderRadius.all(
                              const Radius.circular(5.0),
                            ),
                          ),
                        ),
                        value: selectedCollege,
                        onChanged: (String newValue) {
                          setState(() {
                            selectedCollege = newValue;
                            student.college = newValue;
                            faculty.college = newValue;
                          });
                        },
                        onSaved: (String value) {
                          selectedCollege = value;
                        },
                        validator: (String value) {
                          if (value == null) {
                            return 'Select college department!';
                          }
                        },
                        items: <String>[
                          'College of Architecture',
                          'College of Allied Health',
                          'College of Business and Accountancy',
                          'College of Computing and Information Technologies',
                          'College of Dentistry',
                          'College of Education, Arts and Science',
                          'College of Engineering',
                          'College of Tourism and Hospitality Management'
                        ].map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value,overflow: TextOverflow.ellipsis,maxLines: 3,),
                          );
                        }).toList(),
                      ),
                    )
                  : responderDropDown(),
              Padding(padding: EdgeInsets.only(bottom: 10.0))
            ],
          ),
        ),
        isActive: _currentStep >= 1,
      ),
      Step(
        title: Text('Account', style: textStyle),
        content: Form(
          key: _formKey[2],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Email*', style: textStyle),
              TextFormField(
                  textInputAction: TextInputAction.next,
                  controller: email,
                  validator: (value) {
                    if (!(emailText.contains(
                            RegExp("\b*@students.national-u\.edu.ph\$")) ||
                        emailText
                            .contains(RegExp("\b*@national-u\.edu.ph\$")))) {
                      return "Sorry, we don' t recognize this email address";
                    }
                  },
                  onChanged: (value) {
                    OTP = '';
                    student.email = value;
                    faculty.email = value;
                    responders.email = value;
                    emailText = value;
                  },
                  decoration: textInputDecoration.copyWith(
                      suffixIcon: TextButton(
                          child: Text(sendOTPString),
                          onPressed: () => _isOTPButtonDisabled ? null :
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
                    student.password = value;
                    faculty.password = value;
                    responders.password = value;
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
              Padding(padding: EdgeInsets.only(bottom: 10.0))
            ],
          ),
        ),
        isActive: _currentStep >= 2,
      ),
      Step(
        title: Text('Others*', style: textStyle),
        content: Form(
          key: _formKey[3],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _buildPWDType(),
//              terms(),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
        isActive: _currentStep >= 3,
      ),
    ];
    return _steps;
  }
}

bool validateStructure(String value) {
  String pattern =
      r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
  RegExp regExp = new RegExp(pattern);
  return regExp.hasMatch(value);
}

String img(){
  return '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';
}