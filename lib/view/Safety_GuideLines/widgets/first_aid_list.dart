import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/Safety_GuideLines/widgets/Aid.dart';
import 'package:nu_ready/view/Safety_GuideLines/widgets/covidGuideLines.dart';
import 'package:nu_ready/view/Safety_GuideLines/widgets/mainBuildingEvac.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'firstAid.dart';

class firstAidList extends StatefulWidget {
  @override
  _firstAidListState createState() => _firstAidListState();
}

class _firstAidListState extends State<firstAidList> {
  String id,names,usersName,ids,officerID,respondersID;

  var type=[
    'ABOUT COVID-19',
    'Earthquake',
    'Fire Extinguisher Tips',
    '3C',
    'Heimlich Maneuver',
    'Seizure First Aid',
    'Basis First Aid for Wound',
    'Sprain or Strains',
    'Beat the Heat',
    'First Aid Electrical Burns',
    'How to treat nosebleeds',
    'First Aid for Animal Bites',
    'Astma Emergency First Aid',
    'Deep Breathing',
    'Treatment of Minor Burns',
    'First Aid Bleeding',

  ];

  var img =
  [
    'assets/images/HC1.png',
    'assets/images/1/drop_cover_holdon.gif',
    'assets/images/2/how-to-use-a-fire-extinguisher-pass.jpg',
    'assets/images/3/3Cs.png',
    'assets/images/4/heimlich maneuver.png',
    'assets/images/5/Seizure First Aid.png',
    'assets/images/6/basic first aid for wound.png',
    'assets/images/7/Sprain, Strains.png',
    'assets/images/fa1.png',
    'assets/images/fa2.png',
    'assets/images/fa3.png',
    'assets/images/fa4.png',
    'assets/images/fa5.png',
    'assets/images/fa6.png',
    'assets/images/fa7.png',
    'assets/images/fa8.png'

  ];
  var imgCard =
  [
    'assets/images/HC1.png',
    'assets/images/1/drop_cover_holdon.gif',
    'assets/images/2/how-to-use-a-fire-extinguisher-pass.jpg',
    'assets/images/3/3Cs.png',
    'assets/images/4/heimlich maneuver.png',
    'assets/images/5/Seizure First Aid.png',
    'assets/images/6/basic first aid for wound.png',
    'assets/images/7/Sprain, Strains.png',
    'assets/images/fa1.png',
    'assets/images/fa2.png',
    'assets/images/fa3.png',
    'assets/images/fa4.png',
    'assets/images/fa5.png',
    'assets/images/fa6.png',
    'assets/images/fa7.png',
    'assets/images/fa8.png'

  ];
  var pages = [['ABOUT COVID 19',covidGuideList()]];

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
    final response = await http.get(Uri.parse('http://192.168.1.7:3000/disasterMode/618ae2a4872d9b2b5c6b9542'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(Uri.parse('http://192.168.1.7:3000/safeNotsafe/${id!=null?id:ids!=null?ids:respondersID!=null?respondersID:officerID!=null?officerID:''}'));
    print(disaster.disaster);
    print("pumpasok sa safe.body ${safe.body.contains(date())}");
//    print("checking" + disaster.date);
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
      body:Container(
        child: ListView.builder(
          itemCount: null == img ? 0 : img.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: (){
                print(type[0]);

                if(index==0) {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => pages[index][1]));
                }else{
                  showDialogFunc(context, img[index],type[index]);
                }
              },
              child: Card(
                color: index==0?Colors.yellow[100]:Colors.white,
                child:Row(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.all(4.0),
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
                            maxLines: 2,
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