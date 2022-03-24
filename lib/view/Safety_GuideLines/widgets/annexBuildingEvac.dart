import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
class annexBuildingEvac extends StatefulWidget {
  @override
  _annexBuildingEvacState createState() => _annexBuildingEvacState();
}

class _annexBuildingEvacState extends State<annexBuildingEvac> {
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
    final safe = await http.get(Uri.parse('https://nureadyserver.herokuapp.com/safeNotsafe/${id!=null?id:ids!=null?ids:respondersID!=null?respondersID:officerID!=null?officerID:''}'));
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
    '12th Floor',
    '12th Floor',

  ];
  var image=[
    'assets/images/Annex/Annex 2nd.gif',
    'assets/images/Annex/Annex 3rd.gif',
    'assets/images/Annex/Annex 4th.gif',
    'assets/images/Annex/Annex 5th.gif',
    'assets/images/Annex/Annex 6th.gif',
    'assets/images/Annex/Annex 7th.gif',
    'assets/images/Annex/Annex 8th.gif',
    'assets/images/Annex/Annex 9th.gif',
    'assets/images/Annex/Annex 10th.gif',
    'assets/images/Annex/Annex 11th.gif',
    'assets/images/Annex/Annex 12th (1).gif',
    'assets/images/Annex/Annex 12th (2).gif',
    'assets/images/Annex/Annex 12th (3).gif',

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Annex Building"),
        backgroundColor: kPrimaryColor,
      ),
      body: Container(
          child: ListView.builder(
              itemCount: null == type ? 0 : type.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    showDialogFunc(context, image[index], type[index]);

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

          width: MediaQuery.of(context).size.width *0.9,
          height: MediaQuery.of(context).size.height*0.5,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                InteractiveViewer(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: Image.asset(img,
                      width: 400,
                      height: 300,
                    ),


                  ),
                ),

                ElevatedButton.icon(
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

              ],
            ),
          ),
        ),
      ),
    );
  });
}