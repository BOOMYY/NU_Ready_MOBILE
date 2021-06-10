import 'package:email_auth/email_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyCons.dart';
import 'package:nu_ready/view/login_screen/login.dart';
import 'shared/constants.dart';
import './student.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:email_validator/email_validator.dart';
import 'package:fluttertoast/fluttertoast.dart';

class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final List<GlobalKey<FormState>> _formKey = [
    GlobalKey<FormState>(),
    GlobalKey<FormState>(),
    GlobalKey<FormState>(),
    GlobalKey<FormState>()
  ];
  int _currentStep = 0;
  GlobalKey<FormState> _formKeys = GlobalKey<FormState>();
  String _contButton = 'Continue';
  Student student = Student('', '', 0, '', '', '', '', '');
  Faculty faculty = Faculty();
  final TextEditingController _pass = TextEditingController();
  final TextEditingController _confirmPass = TextEditingController();
  final TextEditingController fname = TextEditingController();
  final TextEditingController lname = TextEditingController();
  final TextEditingController contactNo = TextEditingController();
  final TextEditingController studentNo = TextEditingController();
  final TextEditingController facultyNo = TextEditingController();
  final TextEditingController college = TextEditingController();
  final TextEditingController adviser = TextEditingController();
  final TextEditingController email = TextEditingController();
  String _pwd = 'YES';
  String selectedCollege;
  String selectedUsers;

  Future save() async {
    Map data = {
      "fname": student.fname,
      "lname": student.lname,
      "contact": student.contact.toString(),
      "studentNo": student.studentNo,
      "college": student.college,
      "email": student.email,
      "password": student.password,
      "pwd": student.pwd,
    };
    String body = json.encode(data);
    http.Response response = await http.post(Uri.parse(
      'http://192.168.254.198:4000/users/signup'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    if (response.body != null) {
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
      "fname": faculty.fname,
      "lname": faculty.lname,
//      "contact":student.contact.toString(),
      "employeeID": faculty.employeeID,
      "college": faculty.college,
      "email": faculty.email,
      "password": faculty.password,
//      "pwd":student.pwd,
    };
    String body = json.encode(data);
    http.Response response = await http.post(Uri.parse(
      'http://192.168.254.198:4000/faculty/signup'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    if (response.body != null) {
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

  Widget _buildPWDType() {
    return new Theme(
      data: Theme.of(context).copyWith(
        canvasColor: Colors.white,
      ),
      child: DropdownButtonFormField(
        decoration: textInputDecoration,
        value: _pwd,
        onChanged: (String newValue) {
          setState(() {
            _pwd = newValue;
            student.pwd = newValue;
          });
        },
        onSaved: (String value) {
          _pwd = value;
          student.pwd = value;
        },
        items:
            <String>['YES', 'NO'].map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(
              value,
              style: TextStyle(color: Colors.black),
            ),
          );
        }).toList(),
      ),
    );
  }

  final TextEditingController _otpController = TextEditingController();

  void sendOTP() async {
    EmailAuth.sessionName = "NU Ready";
    var res = await EmailAuth.sendOtp(receiverMail: student.email);
    if (student.email.contains(RegExp("\b*@students.national-u\.edu.ph\$"))) {
      if (res) {
        Fluttertoast.showToast(
            msg: "Check your email for the OTP",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.blue,
            textColor: Colors.white,
            fontSize: 16.0);
        print('OTP sent');
      } else {
        Fluttertoast.showToast(
            msg: "There is a problem sending your OTP",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0);
        print('OTP sent');
        print('OTP !sent');
      }
    } else {
      Fluttertoast.showToast(
          msg: "Sorry, we don't recognize this email address",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
      print('Invalid Email');
    }
  }

  var verified = false;

  void verifyOTP() {
    var res = EmailAuth.validate(
        receiverMail: student.email, userOTP: _otpController.text);
    if (res) {
      print('OTP Verified');
      verified = res;
    } else {
      print('OTP !Verified');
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
        width: 500,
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

//                      setState(() {
//                        this._currentStep = step;
//                        if(this._currentStep<3){
//                          _contButton = 'Continue';
//                        }else{_contButton = 'Finish';}
//                      });
                    },
                    onStepContinue: () {
                      setState(() {
                        if (this._currentStep == 2) {
                          _contButton = 'Continue';
                          this._currentStep = this._currentStep + 1;
                        } else if (this._currentStep <
                            this._signupSteps().length - 1) {
                          _contButton = 'Continue';
                          this._currentStep = this._currentStep + 1;
                          print(this._currentStep);
                        } else {
                          if (selectedUsers == 'Students') {
                            print("Andito students");
                          } else if (selectedUsers == 'Faculty') {
                            print("ANDITO AKO");
//                            facultySave();
                          }
//
//                          fname.clear();
//                          lname.clear();
//                          contactNo.clear();
//                          studentNo.clear();
//                          college.clear();
//                          adviser.clear();
//                          email.clear();
//                          _pass.clear();
//                          _confirmPass.clear();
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
                        text: "Already have an acoount?",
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
              Text('First name*', style: textStyle),
              TextFormField(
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
                },
                decoration: textInputDecoration,
              ),
              Text('Last name*', style: textStyle),
              TextFormField(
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
                      return 'Invalid input of contact number, must contain 11 numbers only';
                    }
                  },
                  onChanged: (value) => student.contact = num.tryParse(value),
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
              Text('User type*'),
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
                      return 'Select college department!';
                    }
                  },
                  items: <String>['Students', 'Faculty', 'Safety Officer']
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
              selectedUsers == 'Students'
                  ? Text('Student no.*', style: textStyle)
                  : Text('Faculty.*', style: textStyle),
              selectedUsers == 'Students'
                  ? TextFormField(
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.number,
                      controller: studentNo,
                      validator: (String value) {
                        if (value.isEmpty) {
                          return 'Invalid input of student number';
                        }
                      },
                      onChanged: (value) {
                        student.studentNo = value;
                      },
                      decoration: textInputDecoration)
                  : TextFormField(
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.number,
                      controller: facultyNo,
                      validator: (String value) {
                        if (value.isEmpty) {
                          return 'Invalid input of faculty number';
                        }
                      },
                      onChanged: (value) {
                        faculty.employeeID = value;
                      },
                      decoration: textInputDecoration),
              Text(
                  'College Department'
                  '*',
                  style: textStyle),
//              TextFormField(
//                  textInputAction: TextInputAction.next,
//                  textCapitalization: TextCapitalization.characters,
//                  controller: college,
//                  validator: (String value){
//                    if(value.isEmpty){
//                      return 'INPUT COLLEGE';
//                    }
//                  },
//                  onChanged: (value){
//                    student.college = value;
//                  },
//                  decoration: textInputDecoration),s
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
                        const Radius.circular(5.0),
                      ),
                    ),
                  ),
                  value: selectedCollege,
                  onChanged: (String newValue) {
                    setState(() {
                      selectedCollege = newValue;
                      student.college = newValue;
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
                    'College of \n Allied Health',
                    'College of Business\n and Accountancy',
                    'College of Computing and \n  Information Technology',
                    'College of Dentistry',
                    'College of Education, \n  Arts and Science',
                    'College of Engineering',
                    'College of Tourism \n  and Hospitality Management'
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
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
                    if (!value.contains(
                        RegExp("\b*@students.national-u\.edu.ph\$"))) {
                      return "Sorry, we don' t recognize this email address";
                    }
                  },
                  onChanged: (value) {
                    student.email = value;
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
                        r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d]{8,}$"))) {
                      return 'must contain at least 8 characters\n 1 number 1 uppercase \n and lowercase letter';
                    }
                  },
                  onChanged: (value) {
                    student.password = value;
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
              Text('Person with disability (PWD)?*', style: textStyle),
              _buildPWDType(),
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
