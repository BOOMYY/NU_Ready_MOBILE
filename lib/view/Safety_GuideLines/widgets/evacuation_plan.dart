import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/Safety_GuideLines/widgets/annexBuildingEvac.dart';
import 'package:nu_ready/view/Safety_GuideLines/widgets/jmbEvac.dart';
import 'package:nu_ready/view/Safety_GuideLines/widgets/mainBuildingEvac.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../style_widgets/style.dart';
import 'package:http/http.dart' as http;

class evacutaion_plan extends StatefulWidget {

  @override
  _evacutaion_planState createState() => _evacutaion_planState();
}

class _evacutaion_planState extends State<evacutaion_plan> {
  String id,names,usersName,ids,officerID,respondersID;

  String date() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat('MMM-dd-yyyy').format(now);
    print(formatDate);
    return formatDate.toString();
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

  void fetchDisasterData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    getUserName();
    getOfficerID();
    getFacultyID();
    getResponders();
    final response = await http.get(Uri.parse(
        'https://nureadyserver.herokuapp.com/disasterMode/618ab0b06006b70870a05c1b'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(Uri.parse('http://192.168.1.6:3000/safeNotsafe/${id!=null?id:ids!=null?ids:respondersID!=null?respondersID:officerID!=null?officerID:''}'));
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
  void initState(){
    super.initState();
    fetchDisasterData();
  }

  var type=[
    'Main Building',
    'Annex',
    'JMB'
  ];

  var image=[
    'assets/images/evac.png',
    'assets/images/evac.png',
    'assets/images/evac.png'
  ];

  var pages=[
    ['Main Building',mainBuildingEvac()],
    ['Annex Building',annexBuildingEvac()],
    ['JMB Building',jmbEvac()]
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: ListView.builder(
          itemCount: null == type ? 0 : type.length,
          itemBuilder: (context, index) {
            return GestureDetector(
                onTap: () {
                  //showDialogFunc(context, image[index], type[index]);
                  Navigator.push(context,MaterialPageRoute(builder:(context)=>pages[index][1]));
                },
                child: Card(
                  child:Row(
                  children: <Widget>[
                    Container(
                      width: 100,
                      height: 100,
                      child: Image.asset(image[index]),),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            type[index],
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  ),
                ),
            );
          }
        )
    ),
    );
  }
}

showDialogFunc(context, img, title){
  return showDialog(context: context, barrierDismissible: false,builder: (context){
    return Center(
      child: Material(
        type: MaterialType.transparency,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          padding: EdgeInsets.all(15),
          width: MediaQuery.of(context).size.width * 0.9,
          height: 430,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: SingleChildScrollView(
                  child: Image.asset(img,
                    width: 300,
                    height: 350,),
                ),

              ), SizedBox(
                width: 250.0,
                child: ElevatedButton.icon(
                    icon: Icon(Icons.close),
                    label: Text('CLOSE',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),),
                    style: ElevatedButton.styleFrom(
                        primary: Color(0xFFFEA596E),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)))
                    ),
                    onPressed: ()  {
                      Navigator.pop(context);

                    }),
              ),
            ],
          ),
        ),
      ),
    );
  });
}