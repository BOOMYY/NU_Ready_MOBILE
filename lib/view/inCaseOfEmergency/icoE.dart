import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/inCaseOfEmergency/addICOE.dart';
import 'package:http/http.dart' as http;
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constanst.dart';

class inCaseOfEmergency extends StatefulWidget {
  @override
  _inCaseOfEmergencyState createState() => _inCaseOfEmergencyState();
}

class _inCaseOfEmergencyState extends State<inCaseOfEmergency> {
  String id;
  String name;
  String gua1, gua2;
  int con1, con2;
  String button;

  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("id");
    });
    print("im here" + id.toString());
  }

  void fetchData() async {
    final response =
        await http.get(Uri.parse('${usersList}${id}'));
    StudentFetch stud = StudentFetch.fromJson(json.decode(response.body));
    print(stud.fname);
    print(response.statusCode);
    if (response.statusCode == 200) {
      setState(() {
        name = stud.fname + stud.lname;
        con1 = stud.contact1;
        con2 = stud.contact2;
        gua1 = stud.guardian1;
        gua2 = stud.guardian2;
      });
    }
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

  String date() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat('MMM-dd-yyyy').format(now);
    print(formatDate);
    return formatDate.toString();
  }

  @override
  void initState() {
    super.initState();
    getUserID().then((value) => fetchData());
    fetchDisasterData();
  }

  Future<void> _refreshICOE() async {
    return getUserID().then((value) => fetchData());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: appBar,
        title: Text(
          'IN CASE OF EMERGENCY',
          style: TextStyle(
            fontFamily: 'Comfortaa',
            fontSize: 14,
          )
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _refreshICOE,
        child: ListView(
          children: [ Container(
            child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(20),
                      child: Container(
                        height: 150,
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          color: kPrimaryColor,
                          child: InkWell(
                              splashColor: Colors.blue.withAlpha(30),
                              onTap: () {
                                button = "1";
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => addICOE(button)));
                              },
                              child: Padding(
                                padding: EdgeInsets.all(20),
                                child: Row(
                                  children: [
                                    Image(
                                      image: AssetImage('assets/icons/icPhone.png'),
                                      width: 80,
                                      height: 80,
                                    ),
                                    Expanded(
                                        child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: <Widget>[
                                              gua1 != null
                                                  ? Text(
                                                "${gua1}",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 20,
                                                    fontFamily: 'Comfortaa',
                                                    fontWeight: FontWeight.bold),
                                              )
                                                  : Text(
                                                "Add Contact",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontFamily: 'Comfortaa'),
                                              ),
                                              con1 != null
                                                  ? Text(
                                                "${con1}",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12,
                                                    fontFamily: 'Comfortaa'),
                                              )
                                                  : Text(""),
                                            ])),
                                  ],
                                ),
                              )),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(20),
                      child: Container(
                        height: 150,
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          color: kPrimaryColor,
                          child: InkWell(
                              splashColor: Colors.blue.withAlpha(30),
                              onTap: () {
                                setState(() {
                                  button = "2";
                                });
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => addICOE(button)));
                              },
                              child: Padding(
                                padding: EdgeInsets.all(20),
                                child: Row(
                                  children: [
                                    Image(
                                      image: AssetImage('assets/icons/icPhone.png'),
                                      width: 80,
                                      height: 80,
                                    ),
                                    Expanded(
                                        flex: 4,
                                        child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: <Widget>[
                                              gua2 != null
                                                  ? Text(
                                                "${gua2}",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 20,
                                                    fontFamily: 'Comfortaa',
                                                    fontWeight: FontWeight.bold),
                                              )
                                                  : Text("Add Contact",
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontFamily: 'Comfortaa')),
                                              con2 != null
                                                  ? Text(
                                                "${con2}",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12,
                                                    fontFamily: 'Comfortaa'),
                                              )
                                                  : Text(""),
                                            ])),
                                  ],
                                ),
                              )),
                        ),
                      ),
                    ),
                  ],
                )),
          ),],

        ),
      ),
//      floatingActionButton: FloatingActionButton.extended(
//        onPressed: () {
//          Navigator.of(context)
//              .push(MaterialPageRoute(builder: (context) => addICOE()));
//        },
//        icon: Icon(Icons.add),
//        backgroundColor: kPrimaryColor,
//        label: Text("ADD"),
//      ),
    );
  }
}
