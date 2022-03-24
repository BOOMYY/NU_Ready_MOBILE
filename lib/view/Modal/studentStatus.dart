import 'dart:convert';

import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/report/widgets/report.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../constanst.dart';
import '../safeOrNotSafeCons.dart';
import 'package:torch_compat/torch_compat.dart';
class safeUnsafe extends StatefulWidget {
  @override
  _safeUnsafeState createState() => _safeUnsafeState();
}

class _safeUnsafeState extends State<safeUnsafe> {


  SafeOrNotSafe details = SafeOrNotSafe('', '', '', '', '', '');
  String id,ids,officerID,respondersID, names,usersName, status, building, floor;
  AudioCache player;
  static const audioFilesPrefix = '';
  final audioPlayer = new AudioPlayer();
  String viewVal;
  String type;
  String remarks;
  String currentUser,currentUserName;


//  Future<String> getCurrentUser() async {
//    SharedPreferences prefs = await SharedPreferences.getInstance();
//    String currentUser;
//
//    if (prefs.getString('id') != null) {
//      currentUser = prefs.getString('id');
//    }else if(prefs.getString('ids') != null){
//      currentUser = prefs.getString('ids');
//    }else if (prefs.getString('officerID') != null){
//      currentUser = prefs.getString('officerID');
//    }
//    else{
//      currentUser = prefs.getString('respondersID');
//    }
//    return currentUser;
//  }

  Future<String> getCurrentUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String currentUserName;

    if (prefs.getString('names') != null) {
      currentUserName = prefs.getString('name');
    }else{
      currentUserName = prefs.getString('fullname');
    }
    return currentUserName;
  }


  Future<Null> getUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("id");
      names = prefs.getString("name");
    });

  }

  Future<Null> getFacultyID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      ids=prefs.getString("ids");
      usersName=prefs.getString('fullname');
    });
  }
  Future<Null> getResponders() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      respondersID=prefs.getString("respondersID");
      usersName=prefs.getString('fullname');
    });

  }
  Future<Null> getOfficerID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      officerID=prefs.getString('officerID');
      usersName=prefs.getString('fullname');
    });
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

  Future sendStatus() async {

    Map data = {
      "name": names!=null?names:usersName,
      "user_ID":id!=null?id:ids!=null?ids:officerID!=null?officerID:respondersID,
      "status": status,
      "date": date(),
      "time": time(),
      "building": " ",
      "floor": " ",
      "responders": "",
      "solvedAt": "",
    };
    String body = json.encode(data);
    http.Response response = await http.post(Uri.parse(
        '${safeNotSafe}post'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    if (response.statusCode == 201) {
      Fluttertoast.showToast(
          msg: "Status Send Succesfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    } else {
      Fluttertoast.showToast(
          msg: "Status Send Failed",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }
  void fetchIfSubmitted()async{
    final safe = await http.get(Uri.parse('${safeNotSafe}${id!=null?id:ids!=null?ids:officerID!=null?officerID:respondersID}'));
    if(safe.body.contains(date())) {
      Fluttertoast.showToast(
          msg: "You Already Submitted A Request Today",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }else{
      sendStatus();
    }}


  void fetchData() async {
    final response = await http.get(Uri.parse('${disasterMode}'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    print(disaster.disaster);
    print(disaster.type);
    if (response.statusCode == 200) {
      setState(() {
        type=disaster.type;
      });
    }
  }

  @override
  void dispose(){
    super.dispose();
    audioPlayer.stop().whenComplete(() => audioPlayer.dispose());
    TorchCompat.turnOff().whenComplete(() => TorchCompat.dispose());
  }

  @override
  void initState(){
    player  = new AudioCache(prefix: audioFilesPrefix, fixedPlayer: audioPlayer);
    fetchData();
    super.initState();
//    getUserName();
    print("IM HERE");
    print(type);
    print(names);
    print(id);
    getUserName();
    getFacultyID();
    getOfficerID();
    getResponders();
     //getCurrentUser().then((value) => currentUser = value);
    // getCurrentUserName().then((value) => currentUserName = value);
  }

  @override
  Widget build(BuildContext context) {
    player.play("audios/sos_alarm_sound.mp3");
    TorchCompat.turnOn();
    return AlertDialog(
      backgroundColor: Colors.red[100],
      title: Text("REPORT SAFETY STATUS"),
      actions: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Center(
              child: Column(
                children: <Widget>[
                  Image.asset(type=='Earthquake'?'assets/icons/equake.png':type=='Bomb'?'assets/icons/bombD.png':type=='Fire' || type=="fire"?'assets/icons/fire.png':'assets/icons/intruders.png',width: 150,height: 150,),
                  Text(type!= null?'${type}':'Loading'),
                  SizedBox(
                    width: 200,
                    child: ElevatedButton(onPressed: (){
                      TorchCompat.turnOff();
                      audioPlayer.stop().whenComplete(() => audioPlayer.dispose());
                      status="I AM SAFE";
                      fetchIfSubmitted();
                      Navigator.pop(context);
                    },child: Text('I AM SAFE'),
                      style:  ElevatedButton.styleFrom(
                        primary: Colors.green,
                      ),),
                  ),
                  SizedBox(
                    width: 200,
                    child: ElevatedButton(onPressed: (){
                      TorchCompat.turnOff();
                      status="I AM NOT SAFE";
                      audioPlayer.pause();
                      showDialog(
                         barrierDismissible: false,
                          context: context,
                          builder: (_) {
                            return buldingFloor();
                          }).then((value) => Navigator.pop(context));
                    },child: Text('I AM NOT SAFE'),
                      style: ElevatedButton.styleFrom(
                        primary: Colors.red,
                      ),
                    ),
                  )
                ],
              ),

            ),

          ],
        )

      ],
    );

  }
}
//
//void safeDialog(BuildContext context){
//  var dialog = AlertDialog(
//    backgroundColor: Colors.green[100],
//    title: Text("STATUS UPDATED"),
//
//  );
//  showDialog(context: context,
//      builder: (BuildContext context){
//        return dialog;
//      });
//}
//void notSafeDialog(BuildContext context){
//  String message;
//  var dialog = AlertDialog(
//    backgroundColor: Colors.red[100],
//    title: Center(child: Text("I AM NOT SAFE")),
//    actions: <Widget>[
//      Center(
//        child: Column(
//          children: <Widget>[
//            SizedBox(
//              width: 200,
//              child: TextFormField(
//                  decoration: InputDecoration(
//                    contentPadding: new EdgeInsets.symmetric(vertical:0 ,horizontal: 10.0),
//                    hintText: "Enter a message",
//                    fillColor: Colors.white30,
//                    filled: true,
//                  ),
//                  maxLines: 10,
//                  minLines: 5,
//                  validator: (String value){
//                    if(value.isEmpty){
//                      return 'PLEASE ENTER SOMETHING';
//                    }
//                  },onSaved: (String value){
//                message = value;
//              }
//              ),
//            ),
//            ElevatedButton(onPressed: (){
//
//            }, child: Text('Send'),
//                style: ElevatedButton.styleFrom(
//                  primary: Colors.red,
//                ))
//          ],
//        ),
//      )
//    ],
//  );
//  showDialog(context: context,
//      builder: (BuildContext context){
//        return dialog;
//      });
//}

class buldingFloor extends StatefulWidget {
  @override
  _buldingFloorState createState() => _buldingFloorState();
}

class _buldingFloorState extends State<buldingFloor> {

  List<String> currentBldg =['Main Building', 'Annex', 'JMB'];
  List<String> floors = ['1st', '2nd', '3rd', '4th', '5th', '6th', '7th', '8th','9th','10th','11th','12th'];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String selectedBldg;
  String selectedFlr;
  List<String>FloorList=['1st', '2nd', '3rd', '4th', '5th', '6th', '7th', '8th','9th','10th','11th','12th'];
  Report report = Report('','','','','','','','','Main Building','1st Floor');
  String flr;
  String currentUser,currentUserName;
  TextEditingController message = TextEditingController();

  AudioCache player;
  static const audioFilesPrefix = '';
  final audioPlayer = new AudioPlayer();


  SafeOrNotSafe details = SafeOrNotSafe('', '','', '','', '');
  String names,status,building,floor,remarks,id,ids,respondersID,facultyID,usersName,officerID;

  Future<Null> getUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("id");
      names = prefs.getString("name");
    });

  }

  Future<Null> getFacultyID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      ids=prefs.getString("ids");
      usersName=prefs.getString('fullname');
    });
  }
  Future<Null> getResponders() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      respondersID=prefs.getString("respondersID");
      usersName=prefs.getString('fullname');
    });

  }
  Future<Null> getOfficerID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      officerID=prefs.getString('officerID');
      usersName=prefs.getString('fullname');
    });
  }

//
//  Future<String> getCurrentUser() async {
//    SharedPreferences prefs = await SharedPreferences.getInstance();
//    String currentUser;
//
//    if (prefs.getString('id') != null) {
//      currentUser = prefs.getString('id');
//    }else if(prefs.getString('ids') != null){
//      currentUser = prefs.getString('ids');
//    }else if (prefs.getString('officerID') != null){
//      currentUser = prefs.getString('officerID');
//    }
//    else{
//      currentUser = prefs.getString('respondersID');
//    }
//    return currentUser;
//  }

  Future<String> getCurrentUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String currentUserName;

    if (prefs.getString('names') != null) {
      currentUserName = prefs.getString('name');
    }else{
      currentUserName = prefs.getString('fullname');
    }
    return currentUserName;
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

  Future sendStatus() async {
    Map data = {
      "name": names!=null?names:usersName,
      "user_ID":id!=null?id:ids!=null?ids:officerID!=null?officerID:respondersID,
      "status": status,
      "date": date(),
      "time": time(),
      "building": report.building,
      "floor": report.floor,
      "responder":"",
      "solvedAt": "",
      "remarks":remarks
    };
    String body = json.encode(data);
    http.Response response = await http.post(Uri.parse(
        '${safeNotSafe}/post'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    if (response.statusCode == 201) {
      Fluttertoast.showToast(
          msg: "Status Send Succesfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    }else {
      Fluttertoast.showToast(
          msg: "Status Failed",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }


  void fetchIfSubmitted()async{
    final safe = await http.get(Uri.parse('${safeNotSafe}${id!=null?id:ids!=null?ids:officerID!=null?officerID:respondersID}'));
    if(safe.body.contains(date())) {
      Fluttertoast.showToast(
          msg: "You Already Submitted A Request Today",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }else{
      sendStatus();
    }}

  @override
  void initState(){
    player  = new AudioCache(prefix: audioFilesPrefix, fixedPlayer: audioPlayer);
    super.initState();
    getUserName();
    getFacultyID();
    getResponders();
    getOfficerID();
//      getCurrentUser().then((value) => currentUser = value);
//      getCurrentUserName().then((value) => currentUserName = value);
  }

  Widget _buildBldgType(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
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
              ),),
            value: selectedBldg,
            onChanged: (val){
              selectedBldg = val;
              report.building  = selectedBldg;
              if(selectedBldg == currentBldg[0]){
                FloorList = floors.sublist(0,floors.length-4);
                print(report.building);
              }else if(selectedBldg == currentBldg[1]){
                FloorList = floors.sublist(0,floors.length);
                print(report.building);
              }else if(selectedBldg == currentBldg[2]){
                FloorList = floors.sublist(0,floors.length-7);

                print(report.building);
              }else{
                FloorList = [];
              }
              print(FloorList);
              setState(() {
                selectedFlr='1st';
                print(selectedBldg);
              });
            },
            validator: (String value){
              if(value==null){
                return 'Please select a building';
              }
            },
            items: currentBldg
                .map<DropdownMenuItem<String>>((String value) {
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


  Widget _buildMessage(){
    return  Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        child: SizedBox(
          width: 300,
          child: TextFormField(
            controller: message,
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
            onSaved: (String value){
              report.message = value;
            },onChanged: (String value){
            report.message = value;
            remarks=value;
          },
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
            value: selectedFlr,
            onChanged: (String newValue){
              setState((){
                selectedFlr = newValue;
                report.floor = newValue;
                print(selectedFlr);

              });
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
  String img;
  String getImage(String image) {

    try {
      img = 'assets/images/${selectedBldg}/${selectedBldg} ${selectedFlr}.gif';
    } catch (e) {
      img = 'assets/images/Annex 1st.gif';
    }
    return img;
  }


  Widget _showExit(){
    return WillPopScope(
      onWillPop:  () async => false,
      child: AlertDialog(
        insetPadding:  EdgeInsets.symmetric(horizontal: 10),
        title: const Text('Emergency Exit'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                child: InteractiveViewer(child: Image.asset(getImage(img),width: 600,)),

              ),
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(onPressed: (){
              Navigator.pop(context);
              Navigator.pop(context);
              audioPlayer.stop().whenComplete(() => audioPlayer.dispose());
              TorchCompat.turnOff().whenComplete(() => TorchCompat.dispose());
          }, child: const Text("Close?"))
        ],
      ),
    );
  }

  @override
  void dispose(){
    super.dispose();
    audioPlayer.stop().whenComplete(() => audioPlayer.dispose());
    TorchCompat.turnOff().whenComplete(() => TorchCompat.dispose());
  }

  @override
  Widget build(BuildContext context) {
    player.play("audios/sos_alarm_sound.mp3");
    TorchCompat.turnOn();
    return AlertDialog(
      title: const Text('Select Floor and Building'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildBldgType(),
                    _buildFloor(),
                    _buildMessage()
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      actions: <Widget>[
        TextButton(
          child: const Text('Submit'),
          onPressed: () async {
            if(_formKey.currentState.validate()) {
              status = "I AM NOT SAFE";
              showDialog(
                barrierDismissible: false,
                  context: context,
                  builder: (_) {
                    return _showExit();
                  });
              fetchIfSubmitted();
            }
          },
        ),

      ],
    );
  }
}
