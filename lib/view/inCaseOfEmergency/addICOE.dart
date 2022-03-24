import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/constanst.dart';
import 'package:nu_ready/view/inCaseOfEmergency/icoE.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
class addICOE extends StatefulWidget {
  final String button;

  addICOE(this.button);

  @override
  _addICOEState createState(){
    return _addICOEState(button);
  }
}

class _addICOEState extends State<addICOE> {
  TextEditingController guardian = TextEditingController();
  TextEditingController number = TextEditingController();
  String numbers,guardians,id;
  final _formKey = GlobalKey<FormState>();
  String name;
  String gua1, gua2;
  int con1, con2;

  final String button;
  _addICOEState(this.button);

  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id= prefs.getString("id");
    });
    print("im here" + id.toString());
  }

  void fetchDisasterData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    getUserID();
    final response = await http.get(Uri.parse(
        '${disasterMode}'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(Uri.parse('${safeNotSafe}${id}'));
    print(disaster.disaster);
    print("pumpasok sa safe.body ${safe.body.contains(date())}");
    print(prefs.getBool('one'));
    if (response.statusCode == 200) {
      print("ditoooooooooo pumapasok");
      if (disaster.disaster == true && (!safe.body.contains(date()))) {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          await showDialog<String>(
            barrierDismissible: false,
            context: context,
            builder: (BuildContext context) =>
            new safeUnsafe(
            ),
          );
        });
      } else {

      }
    }
  }

  String date() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat('MMM-dd-yyyy').format(now);
    print(formatDate);
    return formatDate.toString();
  }


  Future<Student> update2() async {
    Map data = {
      "contact2": number.text,
      "guardian2": guardian.text,
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('${usersList}${id}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    if (response.statusCode == 200) {
      Fluttertoast.showToast(
          msg: "Updated Successfully pull to refresh to see changes",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    } else {
      Fluttertoast.showToast(
          msg: "Failed Update",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }


  Future<Student> update() async {
    Map data = {
      "contact1": number.text,
      "guardian1": guardian.text,
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('${usersList}${id}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    if (response.statusCode == 200) {
      Fluttertoast.showToast(
          msg: "Updated Successfully pull to refresh to see changes",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    } else {
      Fluttertoast.showToast(
          msg: "Failed Update",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }

  void fetchData() async {
    final response =
    await http.get(Uri.parse('${usersList}${id}'));
    StudentFetch stud = StudentFetch.fromJson(json.decode(response.body));
    print(stud.fname);
    print(response.statusCode);
    if (response.statusCode == 200) {
      setState(() {
        name = stud.fname + stud.lname;
        con1 = stud.contact1;
        con2 = stud.contact2;
        gua1 = stud.guardian1;
        gua2 = stud.guardian2;
      });
    }
  }

  @override
  void dispose(){
    super.dispose();
    fetchData();
  }

  @override
  void initState(){
    super.initState();
    getUserID();
    fetchDisasterData();
    print("im here button"+button);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: (){
            Navigator.pop(context);
            fetchData();
          },
        ),
        title: Text("Add Emergency Contact",style: textStyleTitle,),
        backgroundColor: kPrimaryColor,
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            children: <Widget>[
              Form(
                  key: _formKey,
                  child: Column(children: <Widget>[
                    Padding(
                      padding: EdgeInsets.fromLTRB(10, 50, 10, 10),
                      child: buildTextFormField(
                          hintText: "Enter guardian name",
                          validator: "Enter guardian name",
                          controller: guardian,
                          ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
                      child: TextFormField(
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          controller: number,
                          validator: (value) {
                            if (value.isEmpty) {
                              return 'Please enter contact number';
                            }else if(value.length!=11){
                              return 'contact number is not valid';
                            }
                          },
                          decoration: InputDecoration(
                            hintText: 'Enter Contact number',
                            fillColor: Colors.white,
                            filled: true,
                            contentPadding:
                            const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
                            border: OutlineInputBorder(
                              borderRadius: const BorderRadius.all(
                                const Radius.circular(4.0),
                              ),
                            ),
                          )),
                    ),
                  ])),
              Padding(
                padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
              child:ElevatedButton(

                  child: Text('Save'),
                  style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 50),
                      primary: kPrimaryColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(5)))),
                  onPressed: () {
                    if (_formKey.currentState.validate()) {
                      if(button=="1"){
                        update();
                      }else if(button=="2"){
                        update2();
                      }
                    }
                  }),
              )
            ],
          ),
        ),
      ),
    );
  }
}




TextFormField buildTextFormField(
    {String hintText,
      String numValidator,
    String validator,
    TextEditingController controller,
      TextInputType input
   }) {
  return TextFormField(
    keyboardType: input,
      textInputAction: TextInputAction.next,
      controller: controller,
      validator: (value) {
        if (value.isEmpty) {
          return validator;
        }else if(value.length!=11){
          return numValidator;
        }
      },

      decoration: InputDecoration(

        hintText: hintText,
        fillColor: Colors.white,
        filled: true,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(
            const Radius.circular(4.0),
          ),
        ),
      ));
}
