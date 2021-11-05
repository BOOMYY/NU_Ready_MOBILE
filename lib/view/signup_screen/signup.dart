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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await showDialog<String>(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) => new AlertDialog(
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
                }
              },
            ),
          ],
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
      "img": student.img = ""
    };
    String body = json.encode(data);
    http.Response response = await http.post(
      Uri.parse('http://192.168.1.6:3000/users/signup'),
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

  Future facultySave() async {
    Map data = {
      "employeeID": faculty.employeeID,
      "fname": faculty.fname,
      "lname": faculty.lname,
      "college": faculty.college,
      "email": faculty.email,
      "password": faculty.password,
      "status": faculty.status = 'Verified',
      "contact": faculty.contact,
      "img": faculty.img = "",
      "pwd": faculty.pwd
    };
    String body = json.encode(data);
    http.Response response = await http.post(
      Uri.parse('http://192.168.1.6:3000/faculty/signupmob'),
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
  }

  Future respondersSave() async {
    Map data = {
      "employeeID": responders.employeeID,
      "fname": responders.fname,
      "lname": responders.lname,
      "email": responders.email,
      "password": responders.password,
      "status": responders.status = 'Verified',
      "contact": responders.contact,
      "img": responders.img = "",
      "college": selectedDepartment,
      "pwd": _pwd,
    };
    String body = json.encode(data);
    http.Response response = await http.post(
      Uri.parse('http://192.168.1.6:3000/responders/signupmob'),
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

  Widget responderDropDown() {
    return DropdownButtonFormField(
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
          child: Text(value),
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
        //Generate new otp first
        generateOTP();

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
      //Generate new otp first
      generateOTP();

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
      body: Container(
        width: 350,
        child: ListView(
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
                                  title: const Text('Sign in'),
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
      ),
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
                width: 400,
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
                      width: 400,
                      child: DropdownButtonFormField(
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
                          'College of \nAllied Health',
                          'College of Business\nand Accountancy',
                          'College of Computing and \nInformation Technologies',
                          'College of Dentistry',
                          'College of Education, \nArts and Science',
                          'College of Engineering',
                          'College of Tourism \nand Hospitality Management'
                        ].map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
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
                    student.email = value;
                    faculty.email = value;
                    responders.email = value;
                    emailText = value;
                  },
                  decoration: textInputDecoration.copyWith(
                      suffixIcon: TextButton(
                          child: Text('Send OTP'),
                          onPressed: () => sendOTP()))),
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
