import 'dart:convert';
import 'dart:async';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/announcement.dart';
import 'package:http/http.dart' as http;
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/SafetyOfficer/safetySafeOrNotCons.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../safeOrNotSafeCons.dart';

class announcementPage extends StatefulWidget {
  const announcementPage({Key key}) : super(key: key);

  @override
  _announcementPageState createState() => _announcementPageState();
}

class _announcementPageState extends State<announcementPage> {
  List data;
  List<AnnouncementFetch> _users;
  bool _loading;
  String names;
  bool dates;
  String id,ids,usersName,respondersID,officerID,currentUser,currentUserName;
  @override
  void initState() {
    fetchData();
    super.initState();
      fetchAnnouncement().then((users) {
      setState(() {
        _users = users;
        _loading = false;
      });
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


  Future<String> getCurrentUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String currentUser;

    if (prefs.getString('id') != null) {
      currentUser = prefs.getString('id');
    }else if(prefs.getString('ids') != null){
      currentUser = prefs.getString('ids');
    }else if (prefs.getString('officerID') != null){
      currentUser = prefs.getString('officerID');
    }
    else{
      currentUser = prefs.getString('respondersID');
    }
    return currentUser;
  }

  Future<String> getCurrentUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String currentUserName;

    if (prefs.getString('names') != null) {
      currentUserName = prefs.getString('name');
    }else{
      currentUserName = prefs.getString('fullname');
    }
    return currentUserName;
  }



//
//  Future<Null> getUserName() async {
//    SharedPreferences prefs = await SharedPreferences.getInstance();
//    setState(() {
//      id = prefs.getString("id");
//      names = prefs.getString("name");
//    });
//
//  }
//
//  Future<Null> getFacultyID() async {
//    SharedPreferences prefs = await SharedPreferences.getInstance();
//    setState(() {
//      ids=prefs.getString("ids");
//      usersName=prefs.getString('fullname');
//    });
//  }
//  Future<Null> getResponders() async {
//    SharedPreferences prefs = await SharedPreferences.getInstance();
//    setState(() {
//      respondersID=prefs.getString("respondersID");
//      usersName=prefs.getString('fullname');
//    });
//
//  }
//  Future<Null> getOfficerID() async {
//    SharedPreferences prefs = await SharedPreferences.getInstance();
//    setState(() {
//      officerID=prefs.getString('officerID');
//      usersName=prefs.getString('fullname');
//    });
//  }

  void fetchData() async {
//    getUserName();
//    getFacultyID();
//    getResponders();
//    getOfficerID();
    getCurrentUser();
    final response = await http.get(Uri.parse(
        'http://192.168.1.6:3000/disasterMode/6114c9d243f87609a25495b2'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
//    final safe = await http.get(Uri.parse('http://192.168.1.6:3000/safeNotsafe/${id!=null?null:ids!=null?ids:respondersID!=null?respondersID:officerID}'));
    final safe = await http.get(Uri.parse('http://192.168.1.6:3000/safeNotsafe/${currentUser}'));
    print(disaster.disaster);
    print(safe.body);
//    print(safe.body);
//    print('DITO PO AKO${safe.body=='[]'}');
    print("checking" + disaster.date);
    if (response.statusCode == 200) {
        print("ditoooooooooo pumapasok");
          if (disaster.disaster == true && safe.body == '[]') {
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

//      if (disaster.disaster == false && disaster.date != date()) {
//        setState(() {
//          dates = true;
//        });
//      } else {
//        print(dates);
//      }
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
  Future<List<AnnouncementFetch>> fetchAnnouncement() async {
    try {
    final String jsonplaceholder = "http://192.168.1.6:3000/announcement";
    final response = await http.get(Uri.parse(jsonplaceholder));
    print(response.body);

    if(200 == response.statusCode){
      final List<AnnouncementFetch> announce = FromJson(response.body);
      return announce;
    } else{
      return List<AnnouncementFetch>();
    }}catch(e){
      return List<AnnouncementFetch>();
    }
  }


  Future<Null> _refreshAnnouncement() async {
    return fetchAnnouncement().then((users) {
      setState(() {
        _users = users;
        _loading = false;
      });
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _refreshAnnouncement,
        child: Container(
              color: Colors.white,
              child:
              _users?.isEmpty ?? true ?
              RefreshIndicator(
                onRefresh: _refreshAnnouncement,
                child: ListView(
                  children: [Center(
                    heightFactor: 1.3,
                    child:
                    SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Image.asset('assets/images/1/empty_announcement.png',height: 250,width: 250,),
                          Text("No announcement for today",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black54,
                          ),),
                          Text("Enjoy the class",style: TextStyle(color: Colors.grey,fontSize: 14),),
                        ],
                      ),
                    ),
                  ),]
                ),
              ): ListView.builder(
                itemCount: null == _users ? 0 : _users.length,
                itemBuilder: (context, index) {
                  AnnouncementFetch user = _users[index];
                  return Card(
                    child: Column(
                        children: <Widget>[
                      CustomListItemTwo(
                      thumbnail: Container(
                        decoration:
                        BoxDecoration(
                          image: DecorationImage(
                            image: (user.severity=='EXTREMELY SEVERE' ? new ExactAssetImage('assets/images/red.png'):(user.severity=='SEVERE' ? new ExactAssetImage('assets/images/orange.png'):new ExactAssetImage('assets/images/yellow.png'))),
                        ),
                        //color: (user.severity == 'EXTREMELY SEVERE' ? Colors.red : user.severity == 'SEVERE' ? Colors.yellow : Colors.white),
                      ),),
                      announcementType: user.type,
                      subject: user.subject,
                      message: user.message,
                      publishDate: user.date,
                      publishTime: user.time,
                      ),]
                    ),
                  );
                },
              ),
            ),
      ),
    );
  }
}
class CustomListItemTwo extends StatefulWidget {
  CustomListItemTwo({
    Key key,
    this.thumbnail,
    this.announcementType,
    this.subject,
    this.message,
    this.publishDate,
    this.publishTime,
  }) : super(key: key);

  final Widget thumbnail;
  final String announcementType;
  final String subject;
  final String message;
  final String publishDate;
  final String publishTime;

  @override
  _CustomListItemTwoState createState() => _CustomListItemTwoState();
}

class _CustomListItemTwoState extends State<CustomListItemTwo> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: SizedBox(
        height: 100,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AspectRatio(
              aspectRatio: 1.0,
              child: widget.thumbnail,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20.0, 0.0, 2.0, 0.0),
                child: _ArticleDescription(
                  announcementType: widget.announcementType,
                  subject: widget.subject,
                  message: widget.message,
                  publishDate: widget.publishDate,
                  publishTime: widget.publishTime,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _ArticleDescription extends StatefulWidget {
  const _ArticleDescription({
    Key key,
    this.announcementType,
    this.subject,
    this.message,
    this.publishDate,
    this.publishTime,
  }) : super(key: key);

  final String announcementType;
  final String subject;
  final String message;
  final String publishDate;
  final String publishTime;

  @override
  __ArticleDescriptionState createState() => __ArticleDescriptionState();
}

class __ArticleDescriptionState extends State<_ArticleDescription> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          flex: 3,
          child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                widget.announcementType,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
              const Padding(padding: EdgeInsets.only(bottom: 2.0)),
              Text(
                widget.subject,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const Padding(padding: EdgeInsets.only(bottom: 2.0)),
              Text(
                widget.message,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12.0,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              Text(
                '${widget.publishDate} - ${widget.publishTime}',
                style: const TextStyle(
                  fontSize: 12.0,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}