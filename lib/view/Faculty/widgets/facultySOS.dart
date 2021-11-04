import 'dart:async';

//import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:nu_ready/view/sos/widgets/sos.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:torch_compat/torch_compat.dart';
//import 'package:audioplayers/audioplayers.dart';

class facultySOS extends StatefulWidget {
  @override
  _facultySOSState createState() => _facultySOSState();
}

class _facultySOSState extends State<facultySOS> {
  String id,name,empNo,verify;
  bool musicIsOn=false;
  bool torchIsOn=false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  List<String> currentBldg =['Main Building', 'Annex', 'JMB'];
  final List<String> floors = ['1st Floor', '2nd Floor', '3rd Floor', '4th Floor', '5th Floor', '6th Floor', '7th Floor', '8th Floor','9th Floor','10th Floor','11th Floor','12th Floor','13th Floor','14th Floor'];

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


  SOS report = SOS('','','','','','','1st Floor');

  Future save() async{
    Map data ={
      "ID":report.ID,
      "name":report.name,
      "status":report.status = "NOT YET ATTENDED",
      "date":report.date = date(),
      "time":report.time = time(),
      "building":report.building,
      "floor":report.floor,
    };
    String body = json.encode(data);
    http.Response response = await http.post(Uri.parse('http://192.168.1.7:3000/sos/post'),headers:{
      'Content-Type':'application/json; charset=utf-8'
    },
      body: body,
    );
    print(response.body);
    if(json.decode(response.body)==201){
      Fluttertoast.showToast(
          msg: "SOS SEND",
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
  Future<Null> getUserID()async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id =prefs.getString("ids");
      name = prefs.getString("fullname");
      empNo = prefs.getString("empID");
    });
    report.ID = id;
    report.name = name;
    print(report.ID);
    print(report.name);
    print(empNo);
  }

  @override
  void initState() {
    player  = new AudioCache(prefix: audioFilesPrefix, fixedPlayer: audioPlayer);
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
      padding: const EdgeInsets.all(8.0),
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
              report.building  = selectedBldg;
              if(selectedBldg == currentBldg[0]){
                FloorList = floors.sublist(0,floors.length-6);
                print(report.building);
              }else if(selectedBldg == currentBldg[1]){
                FloorList = floors.sublist(0,floors.length);
                print(report.building);
              }else if(selectedBldg == currentBldg[2]){
                FloorList = floors.sublist(0,floors.length-9);
                print(report.building);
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
                report.floor = newValue;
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
      backgroundColor: Colors.white,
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
            Text("REQUEST FOR HELP",style: textStyleTitle,),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget> [
              Padding(
                padding: const EdgeInsets.all(15.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[

                      Center(
                        child: Text("Press and Hold for 3 seconds to activate",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),),
                      ),
                    ],
                  ),
                ),
              Form(
                key: _formKey,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildBldgType(),
                    _buildFloor(),
                  ],
                ),
              ),
              //TODO SOS BUTTON HERE
              GestureDetector(
                onPanCancel: ()=>
                    Fluttertoast.showToast(
                        msg: "HOLD BUTTON FOR 3 SECONDS!",
                        toastLength: Toast.LENGTH_LONG,
                        gravity: ToastGravity.BOTTOM,
                        backgroundColor: Colors.red,
                        textColor: Colors.white,
                        fontSize: 16.0).then((value) => _timer?.cancel(),),
                onPanDown: (_) =>{
                  _timer = Timer(Duration(seconds: 3), (){
                    if(_formKey.currentState.validate()){
                      save();
                      setState(() {
                        torchIsOn = true;
                        TorchCompat.turnOn();
                        musicIsOn = true;
                        player.play("audios/sos_alarm_sound.mp3");
                      });
                    }
                    // _audioCache.play('purge.mp3');
                  })},

//                child: Padding(
//                  padding: EdgeInsets.symmetric(vertical: 1 * SizeConfig.heightMultiplier),
                child: Image.asset("assets/icons/sos-button.png",
                    height: 250,
                    fit: BoxFit.fill),
//                ),
              ),
              //TODO CONTEXT: WILL APPEAR ONLY AFTER CLICKING SO DAPAT NA-KAHIDE MUNA
              Text("Looking for help!!!",
                style: TextStyle(
                  fontSize: 32.0,
                  fontWeight: FontWeight.bold,
                ),),
              //TODO LOCATION: WILL APPEAR ONLY AFTER CLICKING SO DAPAT NA-KAHIDE MUNA
              Center(

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:<Widget>[
                          Text(
                              'TURN ON SOUNDS'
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
                                print(musicIsOn);
                              });
                            },
                          ),Text(
                              'TURN ON TORCH'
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
    );
  }
}
