import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:http/http.dart' as http ;
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:nu_ready/view/SafetyOfficer/safetySafeOrNotCons.dart';
import 'package:nu_ready/view/my_flutter_app_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SafetyOfficerSafeOrNot extends StatefulWidget {
  @override
  _SafetyOfficerSafeOrNotState createState() => _SafetyOfficerSafeOrNotState();
}

class _SafetyOfficerSafeOrNotState extends State<SafetyOfficerSafeOrNot> {
  List data;
  List<SafeOrUnsafeFetch> _safeOrNot;
  bool _loading;
  String id;
  String status;
  String names;
  String solvedAt;
  @override

  void initState() {
    getUserName();
    super.initState();
    fetchSafeOrUnsafe().then((reports) {
      setState(() {
        _safeOrNot = reports;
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

  Future<Null> getUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      names= prefs.getString("fullname");
      if(names==null){
        names=prefs.getString("name");
      }else if(names==null){
        names=prefs.getString("");
      }
    });
    print("im here" + names.toString());
  }

  Future<List<SafeOrUnsafeFetch>> fetchSafeOrUnsafe() async {
    try {
      final String jsonplaceholder = "http://192.168.254.198:3000/safeNotsafe";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.body);

      if(response.statusCode == 200){
        final List<SafeOrUnsafeFetch> safeOrNot = usersFromJson(response.body);
        return safeOrNot;
      } else{
        return List<SafeOrUnsafeFetch>();
      }}catch(e){
      return List<SafeOrUnsafeFetch>();
    }
  }

  Future<Null> _refreshAnnouncement() async {
    return fetchSafeOrUnsafe().then((reports) {
      setState(() {
        _safeOrNot = reports;
        _loading = false;
      });
    });
  }

  Future<SafeOrUnsafeFetch> update(status,names,solvedAt) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    Map data = {
      "status": status,
      "responders": names,
      "solvedAt": solvedAt

    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('http://192.168.254.198:3000/safeNotsafe/${id}'),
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
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: Text(
            "SAFE AND UNSAFE "
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _refreshAnnouncement,
        child: Container(
          child: _safeOrNot?.isEmpty??true?
          Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Image.asset('assets/images/1/just_empty.png',height: 250,width: 250,),
                  Text("Nothing to show here",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black54,
                    ),),
                  Text("it seems empty, try to comeback later",style: TextStyle(color: Colors.grey,fontSize: 14),),
                ],
              ),
            ),
          ):ListView.builder(
            itemCount: null==_safeOrNot?0:_safeOrNot.length,
            itemBuilder: (context, index){
              SafeOrUnsafeFetch reports = _safeOrNot[index];
              print(reports.id);
              print(reports.building);
              print(reports.date);
              return Slidable(
                actionPane: SlidableDrawerActionPane(),

                child: Card(
                  child: Column(
                      children: <Widget>[
                        CustomListItemTwo(
//                            thumbnail: Container(
//                              decoration:
//                              BoxDecoration(
//                                image: DecorationImage(
//                                  image:  new ExactAssetImage('assets/images/red.png')
//                                ),
//                                //color: (user.severity == 'EXTREMELY SEVERE' ? Colors.red : user.severity == 'SEVERE' ? Colors.yellow : Colors.white),
//                              ),
//                            ),
                          announcementType: reports.status,
                          subject: reports.name,
                          message: "${reports.building}  ${reports.floor}",
                          publishDate: reports.date,
                          publishTime: reports.time,
                          status: reports.status,
                        ),]
                  ),
                ),
                secondaryActions:<Widget>[
                  IconSlideAction(
                    caption: 'Safe',
                    color: Colors.green,
                    icon: Icons.check_circle,
                    onTap: (){
                      id = reports.id;
                      status = "I AM SAFE";
                      solvedAt= date()+' '+time();
                      update(status,names,solvedAt);
                      print(reports.id);
                      print('Anata no daijōbu');
                    },
                  ),
                  IconSlideAction(
                    caption: 'Not Safe',
                    color: Colors.red,
                    icon: IconData(59083, fontFamily: 'MaterialIcons'),
                    onTap: (){
                      id = reports.id;
                      status = "I AM NOT SAFE";
                      solvedAt="";
                      update(status,names,solvedAt);
                      print(reports.id);
                      print('Omae wa mou shinderu');
                    },
                  ),
                ],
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
//    this.thumbnail,
    this.announcementType,
    this.subject,
    this.message,
    this.publishDate,
    this.publishTime,
    this.status
  }) : super(key: key);

//  final Widget thumbnail;
  final String announcementType;
  final String subject;
  final String message;
  final String publishDate;
  final String publishTime;
  final String status;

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
//            AspectRatio(
//              aspectRatio: 1.0,
//              child: widget.thumbnail,
//            ),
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
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                width: 100,
                height: 30,
                decoration: BoxDecoration(
                  color:  (widget.status=="I AM SAFE"?Colors.green:Colors.red),
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20.0),
                      bottomRight: Radius.circular(20.0),
                      topLeft: Radius.circular(20.0),
                      bottomLeft: Radius.circular(20.0)),

                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(widget.status,style: TextStyle(color: Colors.white),),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                widget.announcementType,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15.0,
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
                style: const TextStyle(
                  fontSize: 12.0,
                  color: Colors.black87,
                ),
              ),
            ],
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

