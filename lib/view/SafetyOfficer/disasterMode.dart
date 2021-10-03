import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:http/http.dart' as http;
import 'package:nu_ready/view/SafetyOfficer/officerCons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:socket_io_client/socket_io_client.dart';

import 'disasterCons.dart';

class disasterMode extends StatefulWidget {
  @override
  _disasterModeState createState() => _disasterModeState();
}

class _disasterModeState extends State<disasterMode> {
  List data = [];
  bool isSwitched;
  String type;
  String pass;
  String id;
  final _formKey = GlobalKey<FormState>();

  Future<Null> getOfficerPass()async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString('officerID');
    });
    print(pass);
  }

  void fetchData() async {
    final response = await http.get(Uri.parse('http://192.168.254.198:3000/disasterMode/6114c9d243f87609a25495b2'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    print(disaster.disaster);
    if (response.statusCode == 200) {
      setState(() {
        isSwitched = disaster.disaster;
        print(disaster.disaster);
      });
    }
    }

    void fetchCPass() async{

    final response = await http.get(Uri.parse('http://192.168.254.198:3000/officer/${id}'));
    OfficerFetch disaster = OfficerFetch.fromJson(json.decode(response.body));
    print(disaster.password);
    if(response.statusCode == 200){
      pass = disaster.password;
      }
    }

  @override
  void initState() {
    getOfficerPass();
    fetchData();
    super.initState();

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
    };
    print(type);
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse(
          'http://192.168.254.198:3000/disasterMode/6114c9d243f87609a25495b2'),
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
          backgroundColor: Colors.red,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset("assets/icons/Group.png",
                height: 30,
              ),
              const SizedBox(width: 5),
              Text("Disaster Mode"),
            ],
          ),
          centerTitle: true,
        ),
        body: Container(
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
                                    fetchCPass();
                                    Navigator.of(context).pop();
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
                                                    Text('Please enter your password for confirmation?'),
                                                  ],
                                                ),
                                                Form(
                                                  key: _formKey,
                                                  child: TextFormField(
                                                    textInputAction: TextInputAction.next,
                                                    obscureText: true,
                                                    validator: (value){
                                                      if (value.isEmpty) {
                                                        return 'Confirm password';
                                                      } else if (value != pass) {
                                                        return 'Password did not match';
                                                      }
                                                    },),
                                                ),
                                              ],
                                            ),
                                          ),
                                          actions: <Widget>[
                                              TextButton(onPressed: (){
                                                if(_formKey.currentState.validate()){
                                                  Navigator.of(context).pop();
                                                  return showDialog<void>(
                                                    context: context,
                                                    barrierDismissible: false, // user must tap button!
                                                    builder: (BuildContext context) {
                                                      return AlertDialog(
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
                                                                  },
                                                                  child: Container(
                                                                    height: 150,
                                                                    width: 150,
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
                                                                  },
                                                                  child: Container(
                                                                    color: Colors.yellow,
                                                                    child: Image.asset("assets/icons/bomb.png",
                                                                        height: 150,
                                                                        width: 150,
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
                                                                  },
                                                                  child: Container(
                                                                    color: Colors.amber[600],
                                                                    child: Image.asset(
                                                                        "assets/icons/emojione-monotone_fire.png",
                                                                        height: 150,
                                                                        width: 150,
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
                                                                  },
                                                                  child: Container(
                                                                    color: Colors.lightBlue[900],
                                                                    child: Image.asset("assets/icons/Group 1.png",
                                                                        height: 150,
                                                                        width: 150,
                                                                        fit: BoxFit.fill),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          )
                                                        ],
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
//              Row(
//                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                children: [
//                  Expanded(
//                    child: GestureDetector(
//                      onTap: (){
//                        type ="Earthquake";
//                        update(isSwitched,type);
//                      },
//                      child: Container(
//                        height: 150,
//                        width: 150,
//                        color: Colors.lime[900],
//                        child: Image.asset(
//                            "assets/icons/ri_earthquake-fill.png",
//                            height: 20,
//                            width: 20,
//                            fit: BoxFit.fill),
//                      ),
//                    ),
//                  ),
//                  SizedBox(width: 10),
//                  Expanded(
//                    child: GestureDetector(
//                      onTap: (){
//                        type ="Bomb Alert";
//                        update(isSwitched,type);
//                      },
//                      child: Container(
//                        color: Colors.yellow,
//                        child: Image.asset("assets/icons/bomb.png",
//                            height: 150,
//                            width: 150,
//                            fit: BoxFit.fill),
//                      ),
//                    ),
//                  ),
//
//                ],
//              ),
//              SizedBox(height: 20,),
//              Row(
//                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                children: [
//                  Expanded(
//                    child: GestureDetector(
//                      onTap: (){
//                        type = "Fire";
//                        update(isSwitched,type);
//                      },
//                      child: Container(
//                        color: Colors.amber[600],
//                        child: Image.asset(
//                            "assets/icons/emojione-monotone_fire.png",
//                            height: 150,
//                            width: 150,
//                            fit: BoxFit.fill),
//                      ),
//                    ),
//                  ),
//                  SizedBox(width: 10),
//                  Expanded(
//                    child: GestureDetector(
//                      onTap: (){
//                        type = "Suspicious Person";
//                        update(isSwitched,type);
//                      },
//                      child: Container(
//                        color: Colors.lightBlue[900],
//                        child: Image.asset("assets/icons/Group 1.png",
//                            height: 150,
//                            width: 150,
//                            fit: BoxFit.fill),
//                      ),
//                    ),
//                  ),
//
//                ],
//              )
            ],
          ),
        ),

      );
    }
  }
