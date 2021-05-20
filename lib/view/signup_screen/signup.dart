import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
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
  final List<GlobalKey<FormState>> _formKey = [GlobalKey<FormState>(),GlobalKey<FormState>(),GlobalKey<FormState>(),GlobalKey<FormState>()];
  int _currentStep = 0;
  GlobalKey<FormState> _formKeys =  GlobalKey<FormState>();
  String _contButton = 'Continue';
  Student student = Student();
  final TextEditingController _pass = TextEditingController();
  final TextEditingController _confirmPass = TextEditingController();
  final TextEditingController fname = TextEditingController();
  final TextEditingController lname = TextEditingController();
  final TextEditingController contactNo = TextEditingController();
  final TextEditingController studentNo = TextEditingController();
  final TextEditingController section = TextEditingController();
  final TextEditingController adviser = TextEditingController();
  final TextEditingController email = TextEditingController();

  Future save() async{
    Map data ={
      "fname":student.fname,
      "lname":student.lname,
      "contact":student.contact,
      "studentNo":student.studentNo,
      "section":student.section,
      "adviser":student.adviser,
      "email":student.email,
      "password":student.password,
      "pwd":true

    };
    String body = json.encode(data);
    http.Response response = await http.post('http://192.168.254.198:4000/users/signup',headers:{
      'Content-Type':'application/json; charset=utf-8'
    },
      body:body,
    );
    print(response.body);
    Fluttertoast.showToast(
        msg: "Sign Up Successfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.green,
        textColor: Colors.white,
        fontSize: 16.0);

      Navigator.push(context, new MaterialPageRoute(builder: (context) =>  loginPage()));


  }


  @override
  Widget build(BuildContext context) {
    return new Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: AppBar(
          backgroundColor: kPrimaryColor,
          toolbarHeight: 120,
          title:Text('Sign up',style: textStyle.copyWith(fontSize: 30.0,fontWeight: FontWeight.bold)),
          elevation: 0,
          centerTitle: true,
      ),
      body: Container(
        child: ListView(
          children: <Widget>[
            Theme(
              data: ThemeData(
                  primaryColor: Colors.yellow,
                  buttonTheme: ButtonThemeData(
                    height: 50,
                    minWidth: 258,
                  ),
      ),

              child: Container(
                margin: const EdgeInsets.only(right: 50.0),
                child: Form(
                  key: _formKeys,
                  child: Stepper(
                    steps: _signupSteps(),
                    currentStep: this._currentStep,
                    onStepTapped: (step){
                      setState(() {
                        this._currentStep = step;
                        if(this._currentStep<3){
                          _contButton = 'Continue';
                        }else{_contButton = 'Finish';}
                      });
                    },
                    onStepContinue: (){
                      setState(() {
                        if(this._currentStep==2){
                          _contButton = 'Finish';
                          this._currentStep = this._currentStep+1;
                        }else if(this._currentStep < this._signupSteps().length -1){
                          _contButton = 'Continue';
                          this._currentStep = this._currentStep+1;
                          print(this._currentStep);
                        }else{
                          save();
                          fname.clear();
                          lname.clear();
                          contactNo.clear();
                          studentNo.clear();
                          section.clear();
                          adviser.clear();
                          email.clear();
                          _pass.clear();
                          _confirmPass.clear();


                        }
                      });
                    },
                    controlsBuilder: (BuildContext context, {VoidCallback onStepContinue, VoidCallback onStepCancel}) {
                      return Row(
                        children: <Widget>[
                          Expanded(
                            child: RaisedButton(
                                color: Colors.yellow,
                                onPressed: () {
                                  if(_formKey[_currentStep].currentState.validate())
                                  onStepContinue();},
                                child: Text(_contButton),
                                shape: RoundedRectangleBorder(
                                  borderRadius: new BorderRadius.circular(15.0),
                                )
                            ),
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
                            ),
                    new TextSpan(
                        text: " Sign in",
                        style: TextStyle(color: Colors.blue),
                      recognizer: new TapGestureRecognizer()..onTap = (){
                         Navigator.push(context, new MaterialPageRoute(builder: (context) => loginPage())) ;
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

  List<Step> _signupSteps(){
    List<Step> _steps = [
      Step(
        title: Text('Personal',style: textStyle),
        content: Form(
          key: _formKey[0],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('First name',style: textStyle),
              TextFormField(
                  controller: fname,
                  validator: (String value){
                    if(value.isEmpty){
                      return 'INPUT FIRST NAME';
                    }
                    return null;
                  },
                  onChanged: (value){
                    student.fname = value;
                    },
                  decoration: textInputDecoration),
              Text('Last name',style: textStyle),
              TextFormField(
                controller: lname,
                  validator: (String value){
                    if(value.isEmpty){
                      return 'INPUT LAST NAME';
                    }
                  },
                  onChanged: (value){
                    student.lname = value;
                  },
                  decoration: textInputDecoration),
              Text('Contact Nos.',style: textStyle),
              TextFormField(
                  keyboardType: TextInputType.number,
                  controller: contactNo,
                  validator: (value){
                    if(value.length != 11){
                      return 'INPUT VALID CONTACT NUMBER';
                    }
                  },
                  onChanged: (value)=> student.contact = num.tryParse(value),

                  decoration: textInputDecoration),
              Padding(padding: EdgeInsets.only(bottom: 10.0)),
            ],
          ),
        ),
        isActive: _currentStep >= 0,


      ),
      Step(
        title: Text('School',style: textStyle),
        content: Form(
          key: _formKey[1],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Student no.',style: textStyle),
              TextFormField(
                controller: studentNo,
                  validator: (String value){
                    if(value.isEmpty){
                      return 'INPUT STUDENT NUMBER';
                    }
                  },
                  onChanged: (value){
                    student.studentNo = value;
                  },
                  decoration: textInputDecoration),
              Text('Section',style: textStyle),
              TextFormField(
                controller: section,
                  validator: (String value){
                    if(value.isEmpty){
                      return 'INPUT COLLEGE SECTION';
                    }
                  },
                  onChanged: (value){
                    student.section = value;
                  },
                  decoration: textInputDecoration),
              Text('Faculty Adviser',style: textStyle),
              TextFormField(
                controller: adviser,
                  validator: (String value){
                    if(value.isEmpty){
                      return 'INPUT FACULTY ADVISER';
                    }
                  },
                  onChanged: (value){
                    student.adviser = value;
                  },
                  decoration: textInputDecoration),
              Padding(padding: EdgeInsets.only(bottom: 10.0))
            ],
          ),
        ),
        isActive: _currentStep >= 1,
      ),
      Step(
        title: Text('Account',style: textStyle),
        content:Form(
          key: _formKey[2],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Email',style: textStyle),
              TextFormField(
                  controller: email,
                  validator: (value) => EmailValidator.validate(value)?null:"Please Enter Valid Email",
                  onChanged: (value){
                    student.email = value;
                  },
                  decoration: textInputDecoration),
              Text('Password',style: textStyle),
              TextFormField(
                controller: _pass,
                  obscureText: true,
                  validator: (value){
                    if(value.length < 8){
                      return 'PASSWORD MUST BE 8 CHARACTERS';
                    }
                  },
                  onChanged: (value){
                    student.password = value;
                  },
                  decoration: textInputDecoration),
              Text('Confirm Password',style: textStyle),
              TextFormField(
                  obscureText: true,
                  controller: _confirmPass,
                  validator: (value){
                    if(value.isEmpty){
                      return 'CONFIRM PASSWORD';
                    }else if(value != _pass.text){
                      return 'Password not match';
                    }
                  },decoration: textInputDecoration),
              Padding(padding: EdgeInsets.only(bottom: 10.0))
            ],
          ),
        ),
        isActive: _currentStep >= 2,
      ),
      Step(
        title: Text('Others',style: textStyle),
        content: Form(
          key: _formKey[3],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Person with disability (PWD)?',style: textStyle),
              Row(children: <Widget>[
                Radio(),
                Text('No',style: textStyle),
                Radio(),
                Text('Yes',style: textStyle),
              ])
            ],
          ),
        ),
        isActive: _currentStep >= 3,
      ),

    ];
    return _steps;
  }

}
