import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/report/widgets/report.dart';
import 'dart:async';
import 'dart:math';
import 'dart:io' as Io;
import 'package:intl/intl.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../constanst.dart';

class respondersReport extends StatefulWidget {
  @override
  _respondersReportState createState() => _respondersReportState();
}

class _respondersReportState extends State<respondersReport> {
  String reportName = "";
  String _currentReport;
  String _possibleReport;
  String message;
  String id;
  String name = "Steeeeeve";
  String empNo = "xxx";
  String verify = "true";
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController _message = TextEditingController();
  final List<String> curPort = ['Accident/Incident'];
  final List<String> hazPort = ['Hazard'];
  String selectedReport;
  String selectedVal;
  final List<String> othPort =[' '];
  List<String> listahan = [];
  String _severeType='1';
  var _pickedimage;
  final picker = ImagePicker();

  String base64Image = "";
  String imgString = null;
  void imageToBase64() async {
    List<int> imageBytes = await _pickedimage.readAsBytes();
    base64Image = base64Encode(imageBytes);
    imgString = base64Image;
    print(base64Image.substring(0, 100));
    print("SUBSTRINGGGGGGGGGGGGGGGGGGGGGGG" + imgString.substring(0, 100));
  }

  Future getImages() async {
    var pickedFile = await picker.getImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxHeight: 1280,
        maxWidth: 720);
    setState(() {
      if (pickedFile != null) {
        _pickedimage = Io.File(pickedFile.path);
        print(_pickedimage);
      } else {
        print('No image selected.');
      }
    });
    imageToBase64();
  }

  List<String> currentBldg = ['Main Building', 'Annex', 'JMB'];
  final List<String> floors = [
    '1st Floor',
    '2nd Floor',
    '3rd Floor',
    '4th Floor',
    '5th Floor',
    '6th Floor',
    '7th Floor',
    '8th Floor',
    '9th Floor',
    '10th Floor',
    '11th Floor',
    '12th Floor',

  ];

  String selectedBldg;
  String selectedFlr;
  List<String> FloorList = [
    '1st Floor',
    '2nd Floor',
    '3rd Floor',
    '4th Floor',
    '5th Floor',
    '6th Floor',
    '7th Floor',
    '8th Floor',
    '9th Floor',
    '10th Floor',
    '11th Floor',
    '12th Floor'
  ];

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

  Report report =
      Report('', '', '', '', '', '', '', '', 'Main Building', '1st Floor');

  Future sendRespondersReport() async {
    Map data = {
      "report": report.report,
      "possibleReport": report.possibleReport,
      "severity": _severeType,
      "message": report.message,
      "ID": report.ID,
      "name": report.name,
      "status": report.status = "NOT YET ATTENDED",
      "remarks":false,
      "date": report.date = date(),
      "time": report.time = time(),
      "building": report.building,
      "floor": report.floor,
      "responder": "",
      "solvedAt": "",
      "image": imgString
    };
    String body = json.encode(data);
    http.Response response = await http.post(
      Uri.parse('${reportsList}/post'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    if (response.body != null) {
      Fluttertoast.showToast(
          msg: "Report sent successfully!",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    } else {
      Fluttertoast.showToast(
          msg: "Report Failed!",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }
  Future sendNotifReportWeb() async{
    Map data ={
      "report":"Report",
      "typeOfReport":report.report,
      "status":report.status = "NOT YET ATTENDED",
      "date":report.date = date(),
      "time":report.time = time(),
    };
    String body = json.encode(data);
    http.Response response = await http.post(Uri.parse('${notifReport}/post'),headers:{
      'Content-Type':'application/json; charset=utf-8'
    },
      body:body,
    );
    print(response.body);
    if(response.statusCode == 201){
      print("andito ako");
    }else{
    }
  }



  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("respondersID");
      name = prefs.getString("fullname");
      empNo = prefs.getString("empID");
    });
    report.ID = id;
    report.name = name;
    print(verify);
    print(report.ID);
    print(report.name);

  }
  void fetchDisasterData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    getUserID();
    final response = await http.get(Uri.parse(
        'https://nureadyserver.herokuapp.com/disasterMode/618ab0b06006b70870a05c1b'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(Uri.parse('https://nureadyserver.herokuapp.com/safeNotsafe/${id}'));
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
    fetchDisasterData();
    _buildReportType();
    _buildBldgType();
    super.initState();
    getUserID();
    date();
    time();
  }

  Widget _buildReportType() {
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
              ),
            ),
            value: _currentReport,
            onChanged: (String newValue) {
              listahan = newValue == 'Slippery Floor' ||
                      newValue == 'Unprotected Electrical Wires' ||
                      newValue == 'Broken Equipment' ||
                      newValue == 'Water Leakage' ||
                      newValue == 'Faulty Pavement/Floor'
                  ? hazPort
                  :listahan = newValue =='Others'?othPort: listahan = newValue == 'Unprotected Electrical Wires'
                      ? hazPort
                      : curPort;
              setState(() {
                if (newValue == 'Slippery Floor' ||
                    newValue == 'Unprotected Electrical Wires' ||
                    newValue == 'Broken Equipment' ||
                    newValue == 'Water Leakage' ||
                    newValue == 'Faulty Pavement/Floor') {
                  selectedReport = 'Hazard';
                  report.possibleReport = 'Hazard';
                } else if (newValue == 'Head Injuries' ||
                    newValue == 'Sprains/Stains' ||
                    newValue == 'Dislocated Joints' ||
                    newValue == 'Fractures/Broken Bones' ||
                    newValue == 'Slip/Fall' ||
                    newValue == 'Panic Attacks' ||
                    newValue == 'Passed Out') {
                  selectedReport = 'Accident/Incident';
                  report.possibleReport = 'Accident/Incident';
                }else if(newValue=='Others'){
                  selectedReport=' ';
                  report.possibleReport=' ';
                }
                _currentReport = newValue;
                report.report = newValue;
              });
            },
            onSaved: (String value) {
              _currentReport = value;
            },
            validator: (String value) {
              if (value == null) {
                return 'Please select possible report/threat!';
              }
            },
            items: <String>[
              'Slippery Floor',
              'Unprotected Electrical Wires',
              'Broken Equipment',
              'Water Leakage',
              'Faulty Pavement/Floor',
              'Head Injuries',
              'Sprains/Stains',
              'Dislocated Joints',
              'Fractures/Broken Bones',
              'Slip/Fall',
              'Panic Attacks',
              'Passed Out',
              'Others'
            ].map<DropdownMenuItem<String>>((String value) {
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

  Widget _buildPossibleReport() {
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
              ),
            ),
            value: selectedReport,
            onChanged: (String newValue) {
              selectedReport = newValue;
              report.possibleReport = newValue;
            },
            onSaved: (String newValue) {
              selectedReport = newValue;
              report.possibleReport = newValue;
            },
            validator: (String value) {
              if (value == null) {
                return 'Please select possible report/threat!';
              }
            },
            items: listahan.map((e) {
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

  Widget _buildBldgType() {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        child: SizedBox(
          width: 300,
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              hintText: "Select building*",
              contentPadding: EdgeInsets.all(10.0),
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: const BorderRadius.all(
                  const Radius.circular(5.0),
                ),
              ),
            ),
            value: selectedBldg,
            onChanged: (val) {
              selectedBldg = val;
              report.building = selectedBldg;
              if (selectedBldg == currentBldg[0]) {
                FloorList = floors.sublist(0, floors.length - 4);
                print(report.building);
              } else if (selectedBldg == currentBldg[1]) {
                FloorList = floors.sublist(0, floors.length);
                print(report.building);
              } else if (selectedBldg == currentBldg[2]) {
                FloorList = floors.sublist(0,floors.length-7);
                print(report.building);
              } else {
                FloorList = [];
              }
              print(FloorList);
              setState(() {
                selectedFlr = '1st Floor';
              });
            },
            validator: (String value) {
              if (value == null) {
                return 'Please select a building';
              }
            },
            items: currentBldg.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text('$value'),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildFloor() {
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
              ),
            ),
            value: selectedFlr,
            onChanged: (String newValue) {
              setState(() {
                selectedFlr = newValue;
                report.floor = newValue;
              });
            },
            validator: (String value) {
              if (value == null) {
                return 'Please select a floor level';
              }
            },
            items: FloorList.map((e) {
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

  Widget _buildMessage() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        child: SizedBox(
          width: 300,
          child: TextFormField(
            controller: _message,
            textInputAction: TextInputAction.next,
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
            minLines: 7,
            onSaved: (String value) {
              report.message = value;
            },
            onChanged: (String value) {
              report.message = value;
            },
          ),
        ),
      ),
    );
  }

  Future<void> _showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('REPORT'),
          content: SingleChildScrollView(
            child: ListBody(
              children: const <Widget>[
                Text('Send this report?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Okay, report it'),
              onPressed: () {
                print("DITO BOI");
                sendNotifReportWeb();
                sendRespondersReport();
                setState(() {
                  selectedReport = null;
                  _currentReport = null;
                  selectedBldg = currentBldg[0];
                  selectedFlr = floors[0];
                  _message.clear();
                  report.floor = selectedFlr;
                  report.building = selectedBldg;
                  report.message = _message.text;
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

  Widget _buildSeverity(){
    return Padding(
      padding:EdgeInsets.all(5.0),
      child: DropdownButtonFormField(
        decoration: InputDecoration(
          hintText: "Select Severity*",
          contentPadding: EdgeInsets.all(8.0),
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
            _severeType = newValue;
          });
        },
        onSaved: (String value){
          _severeType = value;
        },
        items:  <String>['1', '2', '3','4','5']
            .map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: new Text(
                    "Type of Report:",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Form(
                  key: _formKey,
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Container(width: MediaQuery.of(context).size.width*0.9,child: _buildReportType()),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Container(width: MediaQuery.of(context).size.width*0.9,child: _buildPossibleReport()),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Container(width: MediaQuery.of(context).size.width*0.9,child: _buildSeverity()),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Container(width: MediaQuery.of(context).size.width*0.9,child: _buildBldgType()),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Container(width: MediaQuery.of(context).size.width*0.9,child: _buildFloor()),
                      ),
                      Divider(
                        thickness: 3,
                      ),
                      Text(
                        "DESCRIPTION(OPTIONAL)",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Container(width: MediaQuery.of(context).size.width*0.9,child: _buildMessage()),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            imgString == null
                                ? ''
                                : imgString.substring(0, 100),
                            style: TextStyle(fontSize: 10),
                          ),
                          IconButton(
                              onPressed: () {
                                getImages();
                              },
                              icon: Icon(Icons.image))
                        ],
                      ),
                      Container(
                          width: MediaQuery.of(context).size.width*0.9,
                      child:ElevatedButton.icon(
                          icon: Icon(Icons.send),
                          label: Text('SEND REPORT'),
                          style: ElevatedButton.styleFrom(
                              primary: kPrimaryColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(5)))),
                          onPressed: () {
                            if (_formKey.currentState.validate()) {
                              _showMyDialog();
                            }
                          })),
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
              Image.asset(
                "assets/icons/ic-title-report.png",
                height: 30,
              ),
              const SizedBox(width: 10),
              Text("REPORT",style:textStyleTitle),
            ],
          ),
        ));
  }
}
