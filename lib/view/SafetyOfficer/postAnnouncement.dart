import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/announcement.dart';
import 'package:nu_ready/view/home/widgets/home_drawer.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constanst.dart';
import 'disasterCons.dart';
class postAnnouncementPage extends StatefulWidget {
  @override
  _postAnnouncementPageState createState() => _postAnnouncementPageState();
}

class _postAnnouncementPageState extends State<postAnnouncementPage> {
  final maxLines = 5;
  String _town;
  String name;
  String disasterList;
  String gender;
  String message;
  String sev,cur;
  String _currentType='EARTHQUAKE ALERT';

  String type='All';
  String officerID,usersName,specificUser;
  TextEditingController _message = TextEditingController();
  TextEditingController _subj = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String _severeType='WARNING';
  Announcement announcement = Announcement('','EARTHQUAKE ALERT','EXTREMELY SEVERE','','','');

  Future<Null> getOfficerID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      officerID=prefs.getString('officerID');
      usersName=prefs.getString('fullname');
    });
  }


  void fetchData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();


    getOfficerID();
    final response = await http.get(Uri.parse(
        '${disasterMode}'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(Uri.parse('${safeNotSafe}${officerID!=null?officerID:''}'));
    print(disaster.disaster);
    print("pumpasok sa safe.body ${safe.body.contains(date())}");
    print("checking" + disaster.date);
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
  @override
  void initState() {
    fetchData();
    super.initState();
    date();
    time();
  }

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


  Future save() async{
    Map data ={
      "subject":announcement.subject,
      "typeOfAnnouncement":announcement.type,
      "severity":announcement.severity,
      "message":announcement.message,
      "date":announcement.date = date(),
      "time":announcement.time = time()
    };
    String body = json.encode(data);
    http.Response response = await http.post(Uri.parse('${specificIP}/${specificUser}/post'),headers:{
      'Content-Type':'application/json; charset=utf-8'
    },
      body:body,
    );
    print(response.body);
    if(response.statusCode==201){
      Fluttertoast.showToast(
          msg: "Announcement Posted Successfully!",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    }else{
      Fluttertoast.showToast(
          msg: "Post Failed!",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }

  Future<void> _showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Post Announcement'),
          content: SingleChildScrollView(
            child: ListBody(
              children: const <Widget>[
                Text('Are you sure you want to post this announcement?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Okay, post it'),
              onPressed: () {
                print("DITO BOI");
                save();
                setState(() {
                  _message.clear();
                  _subj.clear();
                });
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



  Widget _buildAlertType(){
    return TextFormField(
      controller: _subj,
      decoration: InputDecoration(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(5)
              )),
          isDense: true,                      // Added this
          contentPadding: EdgeInsets.all(10),
          hintText: 'E.G ALERT'
      ),
      validator: (String value){
        if(value.isEmpty){
          return 'Subject required';
        }
      },onSaved: (String value){
      name = value;
    },onChanged: (String value){
        announcement.subject = value;
    },
    );
  }

  Widget _buildDisasterType(){
    return Container(
      child:SizedBox(
        width: 300,
      child:DropdownButtonFormField(
      decoration: InputDecoration(
        hintText: "Select disaster type*",
        contentPadding: EdgeInsets.all(10.0),
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(
            const Radius.circular(5.0),
          ),
        ),
      ),
      value: _currentType,
      validator: (String value) {
        if(value.isEmpty){
          return 'Please Select';
        }
      },
      onChanged: (String newValue) {
          setState(() {
          _currentType = newValue;
          announcement.type = newValue;
         });
        },
      onSaved: (String value){
        _currentType = value;
        announcement.type = value;
      },
        items: <String>['EARTHQUAKE ALERT', 'EARTHQUAKE DRILL', 'FIRE ALERT', 'FIRE DRILL', 'BOMB THREAT', 'BOMB DRILL','SUSPICIOUS PERSON', 'ANNOUNCEMENT', 'NOTICE', 'ATTENTION']
            .map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
    )));
  }

  Widget _buildSeverity(){
    return DropdownButtonFormField(
      decoration: InputDecoration(
        hintText: "Select Severity*",
        contentPadding: EdgeInsets.all(10.0),
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(
            const Radius.circular(5.0),
          ),
        ),
      ),
      value: _severeType,
      onChanged: (String newValue) {
        setState(() {
          if(newValue == 'WARNING'||newValue=='SEVERE'||newValue =='EXTREMELY SEVERE'){
            setState(() {
              type='All';
            });
          }else if(newValue==' '){
            setState(() {
              type='Students';
            });
          }
          _severeType = newValue;
          announcement.severity = newValue;
        });
      },
      onSaved: (String value){
        _severeType = value;
        announcement.severity = value;
      },
      items: <String>['WARNING','SEVERE', 'EXTREMELY SEVERE',' ']
          .map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }

  Widget recipient(){
    return DropdownButtonFormField(
      decoration: InputDecoration(
        hintText: "Select Recipient*",
        contentPadding: EdgeInsets.all(10.0),
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(
            const Radius.circular(5.0),
          ),
        ),
      ),
      value: type,
      onChanged: (String newValue) {
        setState(() {
          type= newValue;
          if(type=='Students') {
            specificUser = 'announcementStudent';
            _severeType = ' ';
          }else if(type=='Responders') {
            specificUser = 'announcementResponders';
            _severeType = ' ';
            print(specificUser);
          }else if(type=='Officers') {
          specificUser = 'announcementOfficer';
          _severeType = ' ';
            print(specificUser);
          }else if(type=='Faculty'){
            specificUser = 'announcementFaculty';
            _severeType = ' ';
            print(specificUser);
          }else if(type == 'All'){
            setState(() {
              _severeType = 'WARNING';
            });
            specificUser = 'announcement';
            print(specificUser);
          }
        });
      },
      onSaved: (String value){
        _severeType = value;
        announcement.severity = value;
      },
      validator: (value) {
        if (value == null) {
          return 'Recipient is required';
        }
      },
      items: <String>['All','Students', 'Responders', 'Officers','Faculty']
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
      controller: _message,
      decoration: InputDecoration(
        contentPadding:
        new EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
        hintText: "Enter a description",
        fillColor: Colors.white30,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(
            const Radius.circular(5.0),
          ),
        ),
      ),
      maxLines: 10,
      minLines: 5,
      validator: (String value){
          if(value.isEmpty){
            return 'Enter a messsage';
          }
      },onSaved: (String value){
          message = value;
    },onChanged: (String value){
          announcement.message = value;
    },
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.all(10),
        top: true,
        left: true,
        right: true,
        bottom: true,
      child:SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
              children: <Widget>[
                Container(
                  padding: EdgeInsets.fromLTRB(20, 0, 20, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text('Recipient',style: TextStyle(fontSize: 12),),
//                      ElevatedButton(
//                        style: ElevatedButton.styleFrom(
//                            primary: Colors.white30,
//                            shape: RoundedRectangleBorder(
//                                borderRadius: BorderRadius.all(Radius.circular(5)))
//                        ),
//                        onPressed: () => {
//
//                        }, child: Text(
//                        'ALL',style: TextStyle(
//                          color: Colors.black
//                      ),
//                      ),
//                      ),
                      recipient(),
                      SizedBox(height: 10,),
                      Text('Subject',style: TextStyle(fontSize: 12)),
                      SizedBox(height: 10,),
                      _buildAlertType(),
                      SizedBox(height: 10,),
                      Text('Type of Announcement',style: TextStyle(fontSize: 12)),
                      SizedBox(height: 10,),
                      _buildDisasterType(),
                      SizedBox(height: 10,),
                      Text('Type of Severity',style: TextStyle(fontSize: 12)),
                      SizedBox(height: 10,),
                      _buildSeverity(),
                      SizedBox(height: 10,),
                      Text('Message',style: TextStyle(fontSize: 12)),
                      _buildMessage(),
                      ElevatedButton.icon(
                        icon: Icon(Icons.send),
                        label: Text('Post Announcement '),
                        style: ElevatedButton.styleFrom(
                            primary: kPrimaryColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(5)))
                        ),
                        onPressed: ()  {
                          if(_formKey.currentState.validate()){
                            _showMyDialog();

                          }
                          _formKey.currentState.save();
                          print(name);
                          print(_currentType);
                          print(_severeType);
                          print(message);
                        },)
                    ],
                  ),
                ),
              ]
          ),
        ),
      ),)

    );
  }
}
