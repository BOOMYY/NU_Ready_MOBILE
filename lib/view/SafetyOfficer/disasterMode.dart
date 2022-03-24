import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:http/http.dart' as http;
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/officerCons.dart';
import 'package:nu_ready/view/SafetyOfficer/safetySafeOrNot.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:socket_io_client/socket_io_client.dart';

import '../constanst.dart';
import 'disasterCons.dart';

class DisasterMode extends StatefulWidget {
  @override
  _DisasterModeState createState() => _DisasterModeState();
}

class _DisasterModeState extends State<DisasterMode> {
  List data = [];
  bool isSwitched;
  Officer officer = Officer();
  bool validated =false;

  String type;
  String pass,email,userPass;
  String id;
  final _formKey = GlobalKey<FormState>();
  http.Response response;

  Future<Null> getOfficerID()async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString('officerID');
      email = prefs.getString('email');
      userPass = prefs.getString('password');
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

  void fetchDisasterData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    getOfficerID();
    final response = await http.get(Uri.parse(
        '${disasterMode}'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(Uri.parse('${safeNotSafe}${id}'));
    print(disaster.disaster);
    print("pumpasok sa safe.body ${safe.body.contains(date())}");
    print(prefs.getBool('one'));
    if (response.statusCode == 200) {
      print("ditoooooooooo pumapasok");
      if (disaster.disaster == true && (!safe.body.contains(date()))) {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          await showDialog<String>(
            barrierDismissible: false,
            context: context,
            builder: (BuildContext context) =>
            new safeUnsafe(),
          );
        });
      } else {

      }
    }
  }


  void fetchData() async {
    final response = await http.get(Uri.parse('${disasterMode}'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    print(disaster.disaster);
    if (response.statusCode == 200) {
      setState(() {
        isSwitched = disaster.disaster;
        print(disaster.disaster);
      });
    }
    }

  Future<Officer> fetchCPass() async {
    Map data = {
      "email": officer.email=email,
      "password": pass,
    };
    String body = json.encode(data);
    response = await http.post(
      Uri.parse('${officerList}signinn'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(json.decode(response.body));

  }
  @override
  void initState() {
    super.initState();
    getOfficerID().whenComplete(() => {
    print(userPass),
        print(email),
    });
    fetchDisasterData();
    fetchData();

//    WidgetsBinding.instance.addPostFrameCallback((_) async {
//      await showDialog<String>(
//        context: context,
//        builder: (BuildContext context) => new AlertDialog(
//          title: new Text("Privacy Notice"),
//          content: new Text("AWET"),
//          actions: <Widget>[
//            new FlatButton(
//              child: new Text("OK"),
//              onPressed: () {
//                Navigator.of(context).pop();
//              },
//            ),
//          ],
//        ),
//      );
//    });
  }

  Future<Disaster> update(isSwitched,type) async {
    Map data = {
      "enabled": isSwitched,
      "type": type,
      "date":date(),
      "time":time(),
    };
    print(type);
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse(
          '${disasterMode}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    if (response.statusCode == 200) {
      Fluttertoast.showToast(
          msg: "Updated Successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    } else {
      Fluttertoast.showToast(
          msg: "Failed Update",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }}



    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.red,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/icons/Group.png",
                height: 30,
              ),
              const SizedBox(width: 5),
              Text("Disaster Mode",style:textStyleTitle),
            ],
          ),
        ),
        body: SingleChildScrollView(
        child:Container(
          padding: EdgeInsets.all(20.0),
          child: Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text("Disaster Mode"),
                  Switch(
                    value: isSwitched,
                    onChanged: (value) {
                      setState(() {
                        isSwitched = value;
                        print(isSwitched);
                      });
                      if(isSwitched==true){
                        return showDialog<void>(
                          context: context,
                          barrierDismissible: false, // user must tap button!
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text('Disaster Mode'),
                              content: SingleChildScrollView(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ListBody(
                                      children: const <Widget>[
                                        SizedBox(height: 10.0,),
                                        Text('Are you sure you want to turn on Disaster mode??'),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              actions: <Widget>[
                                TextButton(
                                  child: const Text('Turn on'),
                                  onPressed: () {
                                    Navigator.of(context).pop();

                                    return showDialog<void>(
                                      context: context,
                                      barrierDismissible: false, // user must tap button!
                                      builder: (BuildContext context) {
                                        return Container(
                                          child: AlertDialog(
                                            insetPadding: EdgeInsets.symmetric(horizontal: 20),
                                            title: const Text('Disaster Mode'),
                                            content: SingleChildScrollView(
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  ListBody(
                                                    children: const <Widget>[
                                                      SizedBox(height: 10.0,),
                                                      Text('Please enter your password for confirmation?'),
                                                    ],
                                                  ),
                                                  Form(
                                                    key: _formKey,
                                                    child: TextFormField(
                                                      textInputAction: TextInputAction.next,
                                                      obscureText: true,
                                                      onChanged: (value){
                                                        pass =value;
                                                      },
                                                      validator: (value){
                                                        if(value.isNotEmpty){
                                                          if(value == userPass){
                                                            validated= true;
                                                          }return 'Invalid credentials';


                                                        }return 'Enter your password';

//                                                        if (value.isEmpty) {
//                                                          return 'Confirm password';
//                                                        } else if (value != pass) {
//                                                          return 'Password did not match';
//                                                        }
                                                      },),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            actions: <Widget>[
                                                TextButton(onPressed: (){
                                                  _formKey.currentState.validate();
                                                  if(validated){
                                                    Navigator.of(context).pop();
                                                    return showDialog<void>(
                                                      context: context,
                                                      barrierDismissible: false, // user must tap button!
                                                      builder: (BuildContext context) {
                                                        return WillPopScope(
                                                          onWillPop: () async => false,
                                                          child: AlertDialog(
                                                            insetPadding: EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                                                            title: const Text('Activate'),
                                                            content: Column(
                                                              mainAxisSize: MainAxisSize.min,
                                                                children: <Widget>[
                                                                  Container(
                                                                    child:Column(
                                                                      children: [
                                                                        SizedBox(height: 10.0,),
                                                                        Text('Please select what type of disaster'),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ],

                                                            ),
                                                            actions: <Widget>[
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                children: [
                                                                  Expanded(
                                                                    child: GestureDetector(
                                                                      onTap: (){
                                                                        type ="Earthquake";
                                                                        update(isSwitched,type);
                                                                        fetchDisasterData();
                                                                        Navigator.pop(context);

                                                                      },
                                                                      child: Container(
                                                                        height: 100,
                                                                        width: 100,
                                                                        color: Colors.lime[900],
                                                                        child: Image.asset(
                                                                            "assets/icons/ri_earthquake-fill.png",
                                                                            height: 20,
                                                                            width: 20,
                                                                            fit: BoxFit.fill),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  SizedBox(width: 10),
                                                                  Expanded(
                                                                    child: GestureDetector(
                                                                      onTap: (){
                                                                        type ="Bomb Alert";
                                                                        update(isSwitched,type);
                                                                        fetchDisasterData();
                                                                        Navigator.pop(context);

                                                                      },
                                                                      child: Container(
                                                                        color: Colors.yellow,
                                                                        child: Image.asset("assets/icons/bomb.png",
                                                                            height: 100,
                                                                            width: 100,
                                                                            fit: BoxFit.fill),
                                                                      ),
                                                                    ),
                                                                  ),

                                                                ],
                                                              ),
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                children: [
                                                                  Expanded(
                                                                    child: GestureDetector(
                                                                      onTap: (){
                                                                        type = "Fire";
                                                                        update(isSwitched,type);
                                                                        Navigator.pop(context);
                                                                        fetchDisasterData();
                                                                      },
                                                                      child: Container(
                                                                        color: Colors.amber[600],
                                                                        child: Image.asset(
                                                                            "assets/icons/emojione-monotone_fire.png",
                                                                            height: 100,
                                                                            width: 100,
                                                                            fit: BoxFit.fill),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  SizedBox(width: 10),
                                                                  Expanded(
                                                                    child: GestureDetector(
                                                                      onTap: (){
                                                                        type = "Suspicious Person";
                                                                        update(isSwitched,type);
                                                                        fetchDisasterData();
                                                                        Navigator.pop(context);

                                                                      },
                                                                      child: Container(
                                                                        color: Colors.lightBlue[900],
                                                                        child: Image.asset("assets/icons/Group 1.png",
                                                                            height: 100,
                                                                            width: 100,
                                                                            fit: BoxFit.fill),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              )
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  }
                                                }, child: Text("Confirm")),
                                                TextButton(onPressed: (){
                                                  setState(() {
                                                    isSwitched=false;
                                                  });
                                                  Navigator.of(context).pop();
                                                },child: Text("Cancel"),
                                                )
                                            ],
                                          ),
                                        );
                                      },
                                    );
                                    Navigator.of(context).pop();
                                  },
                                ),
                                TextButton(
                                  child: const Text('Cancel'),
                                  onPressed: () {
                                    setState(() {
                                      isSwitched=false;
                                    });
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      }else{
                        isSwitched=false;
                        update(isSwitched, "off");
                      }
                    },
                    activeTrackColor: Colors.lightGreenAccent,
                    activeColor: Colors.green,
                  ),
                ],
              ),
              SizedBox(height: 20,),

            ],
          ),
        ),
        ),
      );
    }
  }