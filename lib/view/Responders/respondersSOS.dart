import 'dart:async';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:nu_ready/view/sos/widgets/sos.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:torch_compat/torch_compat.dart';

import '../constanst.dart';


class respondersSOS extends StatefulWidget {
  @override
  _respondersSOSState createState() => _respondersSOSState();
}

class _respondersSOSState extends State<respondersSOS> {
  String id, name, studentNo, verify;
  bool musicIsOn=false;
  bool torchIsOn=false;
  bool isDispose = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  List<String> currentBldg =['Main Building', 'Annex', 'JMB'];
  final List<String> floors = ['1st Floor', '2nd Floor', '3rd Floor', '4th Floor', '5th Floor', '6th Floor', '7th Floor', '8th Floor','9th Floor','10th Floor','11th Floor','12th Floor'];
  AudioCache player;
  static const timerFinishedAudio = "purge.mp3";
  static const audioFilesPrefix = '';
  final audioPlayer = new AudioPlayer();

  String selectedBldg;
  String selectedFlr;
  List<String>FloorList=[];
  Timer _timer;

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

  SOS sos = SOS('', '', '', '', '', '', '1st FLoor');

  Future save() async {
    Map data = {
      "ID": sos.ID,
      "name": sos.name,
      "status": sos.status = "NOT YET ATTENDED",
      "date": sos.date = date(),
      "time": sos.time = time(),
      "building": sos.building,
      "floor": sos.floor
    };
    String body = json.encode(data);
    http.Response response = await http.post(
      Uri.parse('${sosList}post'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    if(response.statusCode==201){
      Fluttertoast.showToast(
          msg: "SOS SENT SUCCESSFULLY",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    }else{
      Fluttertoast.showToast(
          msg: "SOS FAILED TO SEND",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }

  Future notifSOS() async {
    Map data = {
      "sos":'Help Request',
      "location": sos.building+' '+sos.floor,
      "status": sos.status = "NOT YET ATTENDED",
      "remarks": false,
      "date": sos.date = date(),
      "time": sos.time = time(),
    };
    String body = json.encode(data);
    http.Response response = await http.post(
      Uri.parse('${notifSos}/post'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    if(response.statusCode==201){
    }else{
    }
  }

  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("respondersID");
      name = prefs.getString("fullname");
      studentNo = prefs.getString("studentNo");
      verify = prefs.getString("verify");
    });
    sos.ID = id;
    sos.name = name;
    print(sos.ID);
    print(sos.name);
    print(verify);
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
    player  = new AudioCache(prefix: audioFilesPrefix, fixedPlayer: audioPlayer);
    fetchDisasterData();
    super.initState();
    getUserID();
    date();
    time();
  }


  @override
  void dispose() {
    if(musicIsOn == true) {
      audioPlayer.pause().whenComplete(() => audioPlayer.dispose());

    }
    TorchCompat.turnOff();
    TorchCompat.dispose();
    print("DISPOSE CONTROLLER...");
    super.dispose();
  }

  Widget _buildBldgType(){
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        child: SizedBox(
          width: 150,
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
              sos.building  = selectedBldg;
              if(selectedBldg == currentBldg[0]){
                FloorList = floors.sublist(0,floors.length-4);
                print(sos.building);
              }else if(selectedBldg == currentBldg[1]){
                FloorList = floors.sublist(0,floors.length);
                print(sos.building);
              }else if(selectedBldg == currentBldg[2]){
                FloorList = floors.sublist(0,floors.length-7);
                print(sos.building);
              }else{
                FloorList = [];
              }
              print(FloorList);
              setState(() {
                selectedFlr='1st Floor';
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


  Widget _buildFloor(){
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        child: SizedBox(
          width: 150,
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
                sos.floor = newValue;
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/icons/ic-title-request-help.png",
              height: 30,
            ),
            const SizedBox(width: 10),
            Text("REQUEST FOR HELP",style:textStyleTitle),
          ],
        ),
      ),
      backgroundColor: Colors.white,
      body: Container(
        width: MediaQuery.of(context).size.width,
        child: SingleChildScrollView(
          child: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[

                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Center(
                        child: Text(
                          "Press and Hold for 3 seconds to activate",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Form(
                  key: _formKey,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                          width: MediaQuery.of(context).size.width/2,
                          child: _buildBldgType()),
                      Container(width:MediaQuery.of(context).size.width/2,child: _buildFloor()),
                    ],
                  ),
                ),

                SizedBox(
                  height: 20.0,
                ),
                //TODO SOS BUTTON HERE
                GestureDetector(
                  onPanDown: (_) => {
                    _timer = Timer(Duration(seconds: 3), () {
                      if (_formKey.currentState.validate()) {
                        notifSOS();
                        save().then((value) => setState(() {
                          torchIsOn = true;
                          TorchCompat.turnOn();
                          musicIsOn = true;
                          player.play("audios/sos_alarm_sound.mp3");
                        }));
                      }

                    }),
                  },

                  onPanCancel: () {
                    if(_timer.tick!=1){
                      Fluttertoast.showToast(
                          msg: "Hold For 3 Seconds",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          backgroundColor: Colors.red,
                          textColor: Colors.white,
                          fontSize: 16.0);
                    }
                    _timer?.cancel();
                  },
//                child: Padding(
//                  padding: EdgeInsets.symmetric(vertical: 1 * SizeConfig.heightMultiplier),
                  child: Image.asset("assets/icons/sos-button.png",
                      height: MediaQuery.of(context).size.height * 0.3,
                      width: MediaQuery.of(context).size.width * 0.7,
                      fit: BoxFit.fill),
//                ),
                ),
                SizedBox(
                  height: 20.0,
                ),
                //TODO CONTEXT: WILL APPEAR ONLY AFTER CLICKING SO DAPAT NA-KAHIDE MUNA
                Text(
                  "Looking for help!!!",
                  style: TextStyle(
                    fontSize: 32.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                //TODO LOCATION: WILL APPEAR ONLY AFTER CLICKING SO DAPAT NA-KAHIDE MUNA
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:<Widget>[
                              Container(
                                width: MediaQuery.of(context).size.width/5,
                                child: Text(
                                    'TURN ON SOUNDS'
                                ),
                              ),
                              Switch(
                                value: musicIsOn,
                                onChanged: (value){
                                  setState(() {
                                    musicIsOn = value;
                                    if(musicIsOn==true){
                                      player.play("audios/sos_alarm_sound.mp3");

                                    }else{
                                      setState(() {
                                        audioPlayer.stop();
                                      });
                                    }
                                    print(musicIsOn);
                                  });
                                },
                              ),Container(
                                width: MediaQuery.of(context).size.width/5,
                                child: Text(
                                    'TURN ON TORCH'
                                ),
                              ),
                              Switch(
                                value: torchIsOn,
                                onChanged: (value){
                                  setState(() {
                                    torchIsOn = value;
                                    if(torchIsOn == true){
                                      TorchCompat.turnOn();
                                    }else{TorchCompat.turnOff();
                                    }
                                    print(torchIsOn);
                                  });
                                },
                              )]),
                      ],
                    ),
                  ),

              ],
            ),
          ),
        ),
      ),
    );
  }

}

