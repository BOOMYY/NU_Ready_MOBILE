import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/Safety_GuideLines/widgets/mainBuildingEvac.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'firstAid.dart';

class covidGuideList extends StatefulWidget {
  @override
  _covidGuideListState createState() => _covidGuideListState();
}

class _covidGuideListState extends State<covidGuideList> {
  String id,names,usersName,ids,officerID,respondersID;

  var type=[
    'HOW TO PROTECT YOURSELF FROM COVID-19',
    'SAFER CHOICE',
    'WHAT TO DO WHEN YOU KNOW YOU HAVE COVID-19',
    'COVID-19 MAY INCUBATE FOR DAYS AFTER EXPOSURE',
    'WHAT TO DO IF YOU FEEL UNWELL',
    'COVID-19 SYMPTOMS',
    'HOW TO WEAR A NON-MEDICAL FABRIC MASK SAFELY',
    'HOW TO WEAR A MEDICAL MASK SAFELY'
  ];

  var img =
  [
    'assets/images/covidGL/covid1.jpg',
    'assets/images/covidGL/covid2.jpg',
    'assets/images/covidGL/covid3.jpeg',
    'assets/images/covidGL/covid4.png',
    'assets/images/covidGL/covid5.jpg',
    'assets/images/covidGL/covid6.png',
    'assets/images/covidGL/covid7.png',
    'assets/images/covidGL/covid8.png'

  ];
  var imgCard =
  [
    'assets/images/covidGL/covid1.jpg',
    'assets/images/covidGL/covid2.jpg',
    'assets/images/covidGL/covid3.jpeg',
    'assets/images/covidGL/covid4.png',
    'assets/images/covidGL/covid5.jpg',
    'assets/images/covidGL/covid6.png',
    'assets/images/covidGL/covid7.png',
    'assets/images/covidGL/covid8.png'

  ];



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
        'http://192.168.1.6:3000/disasterMode/6114c9d243f87609a25495b2'));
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


  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width * 0.6;
    return Scaffold(
      appBar: AppBar(
        title: Text('COVID GUIDELINES'),
        centerTitle: true,
        backgroundColor: kPrimaryColor,
      ),
      body:Container(
        child: ListView.builder(
          itemCount: null == img ? 0 : img.length,
          itemBuilder: (context, index) {
            return GestureDetector(
                onTap: (){
                    showDialogFunc(context, img[index],type[index]);
                },
                child: Card(
                  child:Row(
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Container(
                          width: 100,
                          height: 100,
                          child: Image.asset(imgCard[index]),
                        ),
                      ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                type[index],
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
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
                  ),)
            );
          },
        ),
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
          height: MediaQuery.of(context).size.height*0.5,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                InteractiveViewer(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(5),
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
      ),
    );
  });
}