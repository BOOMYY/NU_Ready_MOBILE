import 'package:audioplayers/audio_cache.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/view/sos/widgets/sos.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:audioplayers/audioplayers.dart';

class Sos_Home extends StatefulWidget {
  @override
  _Sos_HomeState createState() => _Sos_HomeState();
}

class _Sos_HomeState extends State<Sos_Home> {
  AudioCache _audioCache;
  String id, name, studentNo, verify;

  final List<String> mainBldg = [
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
  final List<String> annex = [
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
    '13th Floor',
    '14th Floor'
  ];
  String selectedBldg;
  String selectedBldgVal;
  List<String> FloorList = [];
  String currentBldg;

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

  SOS report = SOS('', '', '', '', '', '', '');

  Future save() async {
    Map data = {
      "ID": report.ID,
      "name": report.name,
      "status": report.status = "Pending",
      "date": report.date = date(),
      "time": report.time = time(),
      "location": report.location = "SAMPLE"
    };
    String body = json.encode(data);
    http.Response response = await http.post(
      Uri.parse('http://192.168.254.198:4000/sos/post'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
  }

  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("id");
      name = prefs.getString("name");
      studentNo = prefs.getString("studentNo");
      verify = prefs.getString("verify");
    });
    report.ID = id;
    report.name = name;
    print(report.ID);
    print(report.name);
    print(verify);
  }

  @override
  void initState() {
    super.initState();
    _audioCache = AudioCache(
        prefix: "audios/",
        fixedPlayer: AudioPlayer()..setReleaseMode(ReleaseMode.STOP));
    getUserID();
    date();
    time();
  }

  Widget _buildBldgType() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        child: SizedBox(
          width: 150,
          child: DropdownButtonFormField(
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
            value: currentBldg,
            onChanged: (String newValue) {
              FloorList = newValue == 'Main Bldg' ? mainBldg : annex;
              setState(() {
                if (newValue == 'Main Bldg') {
                  selectedBldg = '1st Floor';
                  //report.possibleReport='1st Floor';
                } else if (newValue == 'Annex') {
                  selectedBldg = '1st Floor';
                  //report.possibleReport='1st Floor';
                }
                currentBldg = newValue;
                //report.report = newValue;
              });
            },
            onSaved: (String value) {
              currentBldg = value;
            },
            validator: (String value) {
              if (value == null) {
                return 'Select what building!';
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

  Widget _buildFloor() {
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
              ),
            ),
            value: selectedBldg,
            onChanged: (String newValue) {
              selectedBldg = newValue;
              //report.possibleReport = newValue;
            },
            onSaved: (String newValue) {
              selectedBldg = newValue;
              //report.possibleReport = newValue;
            },
            validator: (String value) {
              if (value == null) {
                return 'Select a floor!';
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
            Text("REQUEST FOR HELP"),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildBldgType(),
                  _buildFloor(),
                ],
              ),

              SizedBox(
                height: 20.0,
              ),

              //TODO SOS BUTTON HERE
              FlatButton(
                onLongPress: () {
                  save();
//                  _audioCache.play('purge.mp3');
                },
                onPressed: () {
                  debugPrint('SOS clicked!');
                },
//                child: Padding(
//                  padding: EdgeInsets.symmetric(vertical: 1 * SizeConfig.heightMultiplier),
                child: Image.asset("assets/icons/sos-button.png",
                    height: 250, fit: BoxFit.fill),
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
              Container(
                alignment: Alignment.bottomCenter,
                child: Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
