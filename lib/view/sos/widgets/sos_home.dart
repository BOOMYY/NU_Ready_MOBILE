import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/view/sos/widgets/sos.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

class Sos_Home extends StatefulWidget {
  @override
  _Sos_HomeState createState() => _Sos_HomeState();
}

class _Sos_HomeState extends State<Sos_Home> {

  String id,name,studentNo;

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


  SOS report = SOS('','','','','','');

  Future save() async{
    Map data ={
      "ID":report.ID,
      "name":report.name,
      "status":report.status = "Pending",
      "date":report.date = date(),
      "time":report.time = time(),
      "location":report.location = "SAMPLE"
    };
    String body = json.encode(data);
    http.Response response = await http.post('http://192.168.254.198:4000/sos/post',headers:{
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


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget> [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                color: gray,
                height: 70,
                child: Expanded(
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
              ),
            ),
            //TODO SOS BUTTON HERE
            FlatButton(
                onLongPress: (){
                  save();
                },
                onPressed: (){
                  debugPrint('SOS clicked!');
                },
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
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
              ),),
            //TODO LOCATION: WILL APPEAR ONLY AFTER CLICKING SO DAPAT NA-KAHIDE MUNA
            Container(
              alignment: Alignment.bottomCenter,
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on,
                      color: Colors.red,
                    ),
                    Text("Location here",
                      style: TextStyle(
                        fontSize: 14,
                      ),),
                  ],
                ),
              ),
            ),
          ],
        ),

      ),
    );
  }
}
