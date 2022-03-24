import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Profile/profClass.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:http/http.dart'as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../constanst.dart';

class AddClass extends StatefulWidget {
  @override
  _AddClassState createState() => _AddClassState();
}

class _AddClassState extends State<AddClass> {
  TextEditingController section = TextEditingController();
  TextEditingController day = TextEditingController();
  TextEditingController start = TextEditingController();
  TextEditingController end = TextEditingController();
  TextEditingController room = TextEditingController();

  ProfClassFetch profClassData;
  String currentUser;
  String type;
  String specificDay;


  void initState() {
    super.initState();
    getUserID();
  }
  Future<Null> getUserID()async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      currentUser = prefs.getString("id");
    });
    print(currentUser);
  }




  Future findProfClass() async{

    Map data ={
      "section":section.text,
      "day":specificDay,
      "start":start.text,
      "end":end.text,
    };

    String body = json.encode(data);
  http.Response response = await http.post(Uri.parse(
        '${profClassList}compare'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );

    print(response);
    if(json.decode(response.body) != null){

      ProfClassFetch profClassFetch = ProfClassFetch.fromJson(json.decode(response.body));

      setState(() {
        profClassData = profClassFetch;
      });

      Fluttertoast.showToast(
          msg: "Class Found",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);

    }else{
      Fluttertoast.showToast(
          msg: "No Class found",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.redAccent,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }

  Future addStudentClass() async{
    Map data ={
      "student_id": currentUser,
      "class_id": profClassData.class_Id,
    };
    String body = json.encode(data);
    http.Response response = await http.post(Uri.parse('${studClassList}/post'),headers:{
      'Content-Type':'application/json; charset=utf-8'
    },
      body:body,
    );

    print(response.body);

    if(response.statusCode == 201){
      Fluttertoast.showToast(
          msg: "Class record added",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);

    }else{
      Fluttertoast.showToast(
          msg: "Failed to add class",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }


  Widget selectDay(){
    return DropdownButtonFormField(
      decoration: InputDecoration(
        hintText: "Day*",
        contentPadding: EdgeInsets.all(10.0),
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(
            const Radius.circular(5.0),
          ),
        ),
      ),
      value: specificDay,
      onChanged: (String newValue) {
        setState(() {
          specificDay= newValue;
//          if(type=='Students') {
//            specificDay = 'announcementStudent';
//          }else if(type=='Responders') {
//            specificDay = 'announcementResponders';
//            print(specificDay);
//          }else if(type=='Officers') {
//            specificDay = 'announcementOfficer';
//            print(specificDay);
//          }else if(type=='Faculty'){
//            specificDay = 'announcementFaculty';
//            print(specificDay);
//          }else{
//            specificDay = 'announcement';
//            print(specificDay);
//          }
        print(specificDay);
        });
      },

      validator: (value) {
        if (value == null) {
          return 'Day is Required';
        }
      },
      items: <String>['MONDAY', 'TUESDAY', 'WEDNESDAY','THURSDAY','FRIDAY','SATURDAY','SUNDAY']
          .map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }

  String _selectedTime;
  Future<void> _show() async {
    final TimeOfDay result = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
        builder: (context, child) {
          return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                // Using 12-Hour format
                  alwaysUse24HourFormat: false),
              // If you want 24-Hour format, just change alwaysUse24HourFormat to true
              child: child);
        });
    if (result != null) {
      setState(() {
        _selectedTime = result.format(context);
        print(_selectedTime);
      });
    }
  }

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text('ADD CLASS',style: TextStyle(fontFamily: 'Comfortaa'),),
        backgroundColor: kPrimaryColor,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            children: <Widget>[
              Form(
                  key: _formKey,
                  child: Column(children: [
                    Padding(
                        padding: EdgeInsets.fromLTRB(10, 30, 10, 10),
                        child: buildTextFormField(
                            hintText: "Section", validator: "Input Section",controller: section)),
                    Text('Example "INF-182"',style: TextStyle(fontSize: 14,color: Colors.grey),),
                    Padding(
                        padding: EdgeInsets.all(10),
//                        child: buildTextFormField(
//                            hintText: "Day", validator: "Input Day",controller: day)
                        child: selectDay(),
                            ),
                    Padding(
                        padding: EdgeInsets.all(10),
                        child: buildTextFormField(
                            hintText: "Start", validator: "Input Time",controller: start)),
                    Text('Example " 01:00AM"',style: TextStyle(fontSize: 14,color: Colors.black),),
//                          child: ElevatedButton.icon(
//                          icon: Icon(Icons.access_time),
//                          label: Text('Select Start Time'),
//                          style: ElevatedButton.styleFrom(
//                              primary: kPrimaryColor,
//                              shape: RoundedRectangleBorder(
//                                  borderRadius: BorderRadius.all(Radius.circular(15)))),
//                          onPressed: () {
//                            print("Button pressed");
//                            print("${section.text}\n ${day.text}\n ${start.text}\n ${end.text}\n");
//                            _show();
//
//                          }),

                    Padding(
                        padding: EdgeInsets.all(10),
                        child: buildTextFormField(
                            hintText: "End", validator: "Input Room",controller: end
//                        child: ElevatedButton.icon(
//                            icon: Icon(Icons.access_time),
//                            label: Text('Select End Time'),
//                            style: ElevatedButton.styleFrom(
//                                primary: kPrimaryColor,
//                                shape: RoundedRectangleBorder(
//                                    borderRadius: BorderRadius.all(Radius.circular(15)))),
//                            onPressed: () {
//                              print("Button pressed");
//                              print("${section.text}\n ${day.text}\n ${start.text}\n ${end.text}\n");
//                              _show();
//
//                            }),
                        )),
                    Text('Example "12:00PM"',style: TextStyle(fontSize: 14,color: Colors.black),),
                  ])),
              ElevatedButton.icon(
                  icon: Icon(Icons.add),
                  label: Text('Add Class'),
                  style: ElevatedButton.styleFrom(
                      primary: kPrimaryColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(15)))),
                  onPressed: () {
                    print("Button pressed");
                    print("${section.text}\n ${day.text}\n ${start.text}\n ${end.text}\n");

                    if (_formKey.currentState.validate()) {
                        findProfClass().then((value) => {
                          if(profClassData.class_Id.isNotEmpty){
                            addStudentClass()
                          }
                        });
                    }

                  }),
            ],
          ),
        ),
      ),
    );
  }

  TextFormField buildTextFormField({String hintText, String validator, TextEditingController controller}) {
    return TextFormField(
        textInputAction: TextInputAction.next,
        controller: controller,
        validator: (String value) {
          if (value.isEmpty) {
            return validator;
          }
        },
        onChanged: (value) {},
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
}
