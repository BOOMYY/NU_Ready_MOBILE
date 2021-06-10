import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/SafetyOfficer/announcement.dart';
import 'package:nu_ready/view/home/widgets/home_drawer.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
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
  String _currentType='EARTHQUAKE';
  String _severeType='EXTREMELY SEVERE';

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Announcement announcement = Announcement('','EARTQUAKE','EXTREMELY SEVERE','','','');


  @override
  void initState() {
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
    http.Response response = await http.post(Uri.parse('http://192.168.254.198:4000/announcement/post'),headers:{
      'Content-Type':'application/json; charset=utf-8'
    },
      body:body,
    );
    print(response.body);
  }



  Widget _buildAlertType(){
    return TextFormField(
      decoration: InputDecoration(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)
              )),
          isDense: true,                      // Added this
          contentPadding: EdgeInsets.all(5),
          hintText: 'E.G ALERT'
      ),
      validator: (String value){
        if(value.isEmpty){
          return 'INPUT TYPE OF ALERT';
        }
      },onSaved: (String value){
      name = value;
    },onChanged: (String value){
        announcement.subject = value;
    },
    );
  }

  Widget _buildDisasterType(){
    return DropdownButtonFormField(
      value: _currentType,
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
        items: <String>['EARTHQUAKE', 'FIRE', 'BOMB THREAT', 'SUSPICIOUS PERSON']
            .map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
    );
  }

  Widget _buildSeverity(){
    return DropdownButtonFormField(
      value: _severeType,
      onChanged: (String newValue) {
        setState(() {
          _severeType = newValue;
          announcement.severity = newValue;
        });
      },
      onSaved: (String value){
        _severeType = value;
        announcement.severity = value;
      },
      items: <String>['EXTREMELY SEVERE', 'MILD SEVERE', 'SEVERE']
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
          message = value;
    },onChanged: (String value){
          announcement.message = value;
    },
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
              children: <Widget>[
                Container(
                  padding: EdgeInsets.fromLTRB(40, 0, 40, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text('Recipient',style: TextStyle(fontSize: 12),),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            primary: Colors.white30,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(5)))
                        ),
                        onPressed: () => {

                        }, child: Text(
                        'ALL',style: TextStyle(
                          color: Colors.black
                      ),
                      ),
                      ),
                      SizedBox(height: 10,),
                      Text('Subject',style: TextStyle(fontSize: 12)),
                      SizedBox(height: 10,),
                      _buildAlertType(),
                      SizedBox(height: 10,),
                      Text('Type of Announcement',style: TextStyle(fontSize: 12)),
                      _buildDisasterType(),
                      Text('Type of Severity',style: TextStyle(fontSize: 12)),
                      _buildSeverity(),
                      Text('Message',style: TextStyle(fontSize: 12)),
                      _buildMessage(),
                      ElevatedButton.icon(
                        icon: Icon(Icons.send),
                        label: Text('Post Announcement '),
                        style: ElevatedButton.styleFrom(
                            primary: kPrimaryColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(15)))
                        ),
                        onPressed: ()  {
                          if(_formKey.currentState.validate()){
                            save();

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
      ),

    );
  }
}
