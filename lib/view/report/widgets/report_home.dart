import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/report/widgets/report.dart';
import 'dart:async';
import 'dart:math';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Report_Home extends StatefulWidget {
  @override
  _Report_HomeState createState() => _Report_HomeState();
}

class _Report_HomeState extends State<Report_Home> {

  String reportName="";
  String _currentReport;
  String currentBldg;
  String _possibleReport;
  String message;
  String id;
  String name = "Steeeeeve";
  String studentNo = "xxx";
  String verify ="true";
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final List<String> curPort = ['Accident/Incident'];
  final List<String> hazPort  =['Hazard'];
  String selectedReport;
  String selectedVal;
  List<String>listahan=[];

  final List<String> mainBldg = ['1st Floor', '2nd Floor', '3rd Floor', '4th Floor', '5th Floor', '6th Floor', '7th Floor', '8th Floor','9th Floor','10th Floor','11th Floor','12th Floor'];
  final List<String> annex  =['1st Floor', '2nd Floor', '3rd Floor', '4th Floor', '5th Floor', '6th Floor', '7th Floor', '8th Floor','9th Floor','10th Floor','11th Floor','12th Floor','13th Floor','14th Floor'];
  String selectedBldg;
  String selectedBldgVal;
  List<String>FloorList=[];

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


  Report report = Report('','','','','','','','');

  Future<Null> getUserID()async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id =prefs.getString("id");
      name = prefs.getString("name");
      studentNo = prefs.getString("studentNo");
      verify = prefs.getString("verify");
    });
    report.ID = id;
    report.name = name;
    print(verify);
    print(report.ID);
    print(report.name);
  }

  @override
  void initState() {
    _buildReportType();
    super.initState();
    getUserID();
    date();
    time();
  }

  Widget _buildReportType(){
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        child: SizedBox(
          width: 300,
          child: DropdownButtonFormField(
            decoration: InputDecoration(
              hintText: "Report type*",
              contentPadding: EdgeInsets.all(10.0),
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: const BorderRadius.all(
                  const Radius.circular(5.0),
                ),
              ),),
            value: _currentReport,
            onChanged: (String newValue){
              listahan = newValue == 'Slippery Floor'? hazPort : listahan = newValue == 'Unprotected Electrical Wires'? hazPort :listahan = newValue == 'Broken Equipment'? hazPort :listahan = newValue == 'Water Leakage'? hazPort :listahan = newValue == 'Faulty Pavement/Floor'? hazPort : curPort;
              setState(() {
              if(newValue=='Slippery Floor'){
                  selectedReport='Hazard';
                  report.possibleReport='Hazard';
                }else if(newValue=='Head Injuries'){
                  selectedReport='Accident/Incident';
                  report.possibleReport='Accident/Incident';
                }
                _currentReport = newValue;
                report.report = newValue;
            });
            },
            onSaved: (String value){
              _currentReport = value;
            },validator: (String value){
            if(value==null){
              return 'Please select possible report/threat!';
            }
          },
            items: <String>['Slippery Floor','Unprotected Electrical Wires', 'Broken Equipment', 'Water Leakage', 'Faulty Pavement/Floor','Head Injuries', 'Sprains/Stains', 'Dislocated Joints', 'Fractures/Broken Bones', 'Slip/Fall', 'Panic Attacks', 'Passed Out']
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
    ),),
    );
  }


  Widget _buildPossibleReport(){
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        child: SizedBox(
          width: 300,
          child: DropdownButtonFormField(
            decoration: InputDecoration(
              hintText: "Select possible report/threat*",
              contentPadding: EdgeInsets.all(10.0),
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: const BorderRadius.all(
                  const Radius.circular(5.0),
                ),
              ),),
            value: selectedReport,
            onChanged: (String newValue){
              selectedReport = newValue;
              report.possibleReport = newValue;
            },
            onSaved: (String newValue){
              selectedReport = newValue;
              report.possibleReport = newValue;
            },
            validator: (String value){
              if(value==null){
                return 'Please select possible report/threat!';
              }
            },
            items: listahan.map((e){
              return DropdownMenuItem<String>(
                value: e,
                child: Text('$e'),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
  Widget _buildBldgType(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        child: SizedBox(
          width: 300,
          child: DropdownButtonFormField(
            decoration: InputDecoration(
              hintText: "Select building*",
              contentPadding: EdgeInsets.all(10.0),
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: const BorderRadius.all(
                  const Radius.circular(5.0),
                ),
              ),),
            value: currentBldg,
            onChanged: (String newValue){
              FloorList = newValue == 'Main Bldg' ? mainBldg : annex;
              setState(() {
                if(newValue=='Main Bldg'){
                  selectedBldg='1st Floor';
                  //report.possibleReport='1st Floor';
                }else if(newValue=='Annex'){
                  selectedBldg='1st Floor';
                  //report.possibleReport='1st Floor';
                }
                currentBldg = newValue;
                //report.report = newValue;
              });
            },
            onSaved: (String value){
              currentBldg = value;
            },validator: (String value){
            if(value==null){
              return 'Please select a building';
            }
          },
            items: <String>['Main Bldg', 'Annex']
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }


  Widget _buildFloor(){
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        child: SizedBox(
          width: 300,
          child: DropdownButtonFormField(
            decoration: InputDecoration(
              hintText: "Select floor level*",
              contentPadding: EdgeInsets.all(10.0),
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: const BorderRadius.all(
                  const Radius.circular(5.0),
                ),
              ),),
            value: selectedBldg,
            onChanged: (String newValue){
              selectedBldg = newValue;
              //report.possibleReport = newValue;
            },
            onSaved: (String newValue){
              selectedBldg = newValue;
              //report.possibleReport = newValue;
            },
            validator: (String value){
              if(value==null){
                return 'Please select a building';
              }
            },
            items: FloorList.map((e){
              return DropdownMenuItem<String>(
                value: e,
                child: Text('$e'),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildMessage(){
    return  Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        child: SizedBox(
          width: 300,
          child: TextFormField(
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              contentPadding: new EdgeInsets.symmetric(vertical:10.0 ,horizontal: 10.0),
              hintText: "Enter a description",
              fillColor: Colors.white30,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: const BorderRadius.all(
                  const Radius.circular(5.0),
                ),
              ),),
            maxLines: 10,
            minLines: 7,
            validator: (String value){
              if(value.isEmpty){
                return 'Please select in the options';
              }
            },onSaved: (String value){
            report.message = value;
          },onChanged: (String value){
            report.message = value;
          },
          ),
        ),
      ),
    );
  }

  Widget showSuccess(){
    return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),
        child: Stack(
          overflow: Overflow.visible,
          alignment: Alignment.topCenter,
          children: [
            Container(
              height: 200,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 70, 10, 10),
                child: Column(
                  children: [
                    Text(
                      'Success',
                      style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      'You have done the action successfuly!',
                      style: TextStyle(fontSize: 14),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    RaisedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      color: Colors.green,
                      child: Text(
                        'Okay',
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Positioned(
                top: -60,
                child: CircleAvatar(
                  backgroundColor: Colors.green,
                  radius: 60,
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 50,
                  ),
                )),
          ],
        ));
  }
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
    http.Response response = await http.post(Uri.parse('http://192.168.254.198:4000/report/post'),headers:{
      'Content-Type':'application/json; charset=utf-8'
    },
      body:body,
    );
    print(response.body);
    if(response.statusCode == 201){
        print("andito ako");
        showSuccess();
    }else{
      Fluttertoast.showToast(
          msg: "Report Failed!",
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
          title: const Text('REPORT'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListBody(
                  children: const <Widget>[
                    Icon(Icons.warning_amber_outlined,size: 24.0,),
                    SizedBox(height: 10.0,),
                    Text('Are you sure you want to report?'),
                  ],
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Report'),
              onPressed: () {
                save();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          child: Column(
            children: <Widget> [
              SizedBox(
                height: 20.0,
              ),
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
                        padding: const EdgeInsets.all(2.0),
                        child: _buildReportType(),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: _buildPossibleReport(),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: _buildBldgType(),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: _buildFloor(),
                      ),
                      SizedBox(
                        height: 20.0,
                      ),
                      Divider(
                        thickness: 2,
                      ),
                      SizedBox(
                        height: 20.0,
                      ),
                      Text("Description (optional)",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                        ),),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: _buildMessage(),
                      ),
                      Container(
                        width: 300.0,
                        child: ElevatedButton.icon(
                          icon: Icon(Icons.send),
                          label: Text('SEND REPORT'),
                          style: ElevatedButton.styleFrom(
                          primary: kPrimaryColor,
                          shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(5.0)))
                          ),
                          onPressed: ()  {
                          if(_formKey.currentState.validate()){
                          _showMyDialog();

                          }}),
                      ),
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



