import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:nu_ready/view/report/widgets/report.dart';
import 'package:progress_state_button/iconed_button.dart';
import 'package:progress_state_button/progress_button.dart';
import 'dart:async';
import 'dart:math';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Report_Home extends StatefulWidget {
  @override
  _Report_HomeState createState() => _Report_HomeState();
}

class _Report_HomeState extends State<Report_Home> {

  ButtonState stateOnlyText = ButtonState.idle;
  ButtonState stateTextWithIcon = ButtonState.idle;
  String reportName="";
  String _currentReport ="EARTHQUAKE";
  String _possibleReport ="EARTHQUAKE";
  String message;
  String id;
  String name = "Steeeeeve";
  String studentNo = "xxx";
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  String date() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat('MMM-dd-yyyy').format(now);
    print(formatDate);
    return formatDate.toString();
  }
  String time() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat.jm().format(now);
    print(formatDate);
    return formatDate.toString();
  }


  Report report = Report('EARTHQUAKE','EARTQUAKE','','','','','','');

  Future save() async{
    Map data ={
      "report":report.report,
      "possibleReport":report.possibleReport,
      "message":report.message,
      "ID":report.ID,
      "name":report.name,
      "status":report.status = "Pending",
      "date":report.date = date(),
      "time":report.time = time()
    };
    String body = json.encode(data);
    http.Response response = await http.post('http://192.168.254.198:4000/report/post',headers:{
      'Content-Type':'application/json; charset=utf-8'
    },
      body:body,
    );
    print(response.body);
  }
  Future<Null> getUserID()async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id =prefs.getString("id");
      name = prefs.getString("name");
      studentNo = prefs.getString("studentNo");

    });
    report.ID = id;
    report.name = name;
    print(report.ID);
    print(report.name);
  }

  @override
  void initState() {
    super.initState();
    getUserID();
    date();
    time();
  }

  Widget buildCustomButton() {
    var progressTextButton = ProgressButton(
      stateWidgets: {
        ButtonState.idle: Text(
          "Idle",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        ButtonState.loading: Text(
          "Loading",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        ButtonState.fail: Text(
          "Fail",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        ButtonState.success: Text(
          "Success",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        )
      },
      stateColors: {
        ButtonState.idle: Colors.grey.shade400,
        ButtonState.loading: Colors.blue.shade300,
        ButtonState.fail: Colors.red.shade300,
        ButtonState.success: Colors.green.shade400,
      },
      onPressed: onPressedCustomButton,
      state: stateOnlyText,
      padding: EdgeInsets.all(8.0),
    );
    return progressTextButton;
  }

  Widget buildTextWithIcon() {
    return ProgressButton.icon(iconedButtons: {
      ButtonState.idle: IconedButton(
          text: "Send Report",
          icon: Icon(Icons.send, color: Colors.white),
          color: kPrimaryColor),
      ButtonState.loading:
      IconedButton(text: "Loading", color: Colors.deepPurple.shade700),
      ButtonState.fail: IconedButton(
          text: "Failed",
          icon: Icon(Icons.cancel, color: Colors.white),
          color: Colors.red.shade300),
      ButtonState.success: IconedButton(
          text: "Success",
          icon: Icon(
            Icons.check_circle,
            color: Colors.white,
          ),
          color: Colors.green.shade400)
    }, onPressed: onPressedIconWithText, state: stateTextWithIcon);
  }

  void onPressedCustomButton() {
    setState(() {
      switch (stateOnlyText) {
        case ButtonState.idle:
          stateOnlyText = ButtonState.loading;
          break;
        case ButtonState.loading:
          stateOnlyText = ButtonState.fail;
          break;
        case ButtonState.success:
          stateOnlyText = ButtonState.idle;
          break;
        case ButtonState.fail:
          stateOnlyText = ButtonState.success;
          break;
      }
    });
  }

  void onPressedIconWithText() {
    switch (stateTextWithIcon) {
      case ButtonState.idle:
        stateTextWithIcon = ButtonState.loading;
        Future.delayed(Duration(seconds: 1), () {
          setState(() {
            stateTextWithIcon = Random.secure().nextBool()
                ? ButtonState.success
                : ButtonState.fail;
          });
        });

        break;
      case ButtonState.loading:
        break;
      case ButtonState.success:
        stateTextWithIcon = ButtonState.idle;
        break;
      case ButtonState.fail:
        stateTextWithIcon = ButtonState.idle;
        break;
    }
    setState(() {
      save();
      stateTextWithIcon = stateTextWithIcon;
    });
  }


  Widget _buildReportType(){
    return DropdownButtonFormField(
      value: _currentReport,
      onChanged: (String newValue){
        setState(() {
          _currentReport = newValue;
          report.report = newValue;
        });
      },
      onSaved: (String value){
        _currentReport = value;
      },
      items: <String>['EARTHQUAKE', 'FIRE', 'BOMB THREAT', 'SUSPICIOUS PERSON']
          .map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }


  Widget _buildPossibleReport(){
    return DropdownButtonFormField(
      value: _possibleReport,
      onChanged: (String newValue){
        _possibleReport = newValue;
        report.possibleReport = newValue;
      },
      onSaved: (String newValue){
        _possibleReport = newValue;
      },
      items: <String>['EARTHQUAKE', 'FIRE', 'BOMB THREAT', 'SUSPICIOUS PERSON']
          .map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }
  Widget _buildMessage(){
    return  TextFormField(
      decoration: InputDecoration(
        contentPadding: new EdgeInsets.symmetric(vertical:0 ,horizontal: 10.0),
        hintText: "Enter a message",
        fillColor: Colors.white30,
        filled: true,
      ),
      maxLines: 10,
      minLines: 5,
      validator: (String value){
        if(value.isEmpty){
          return 'PLEASE ENTER SOMETHING';
        }
      },onSaved: (String value){
      report.message = value;
    },onChanged: (String value){
      report.message = value;
    },
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: <Widget> [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: new Text("Type of Report:",
                    style: TextStyle(
                      fontSize: 18 ,
                      fontWeight: FontWeight.w500,
                    ),),
                ),
              ),
              Form(
                key: _formKey,
                  child: Column(
                    children: <Widget> [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: _buildReportType(),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: _buildPossibleReport(),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: _buildMessage(),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      buildTextWithIcon(),
                    ],
                  ))
            ],
          ),
        ),
        appBar: AppBar(
          backgroundColor: kPrimaryColor,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/icons/ic-title-report.png",
                height: 30,
              ),
              const SizedBox(width: 10),
              Text("REPORT"),
            ],
          ),
        )
    );
  }
}


