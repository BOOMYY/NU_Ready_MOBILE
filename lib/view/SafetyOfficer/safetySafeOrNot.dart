import 'dart:convert';

import 'package:badges/badges.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:http/http.dart' as http ;
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/safetySafeOrNotCons.dart';
import 'package:nu_ready/view/my_flutter_app_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constanst.dart';
import 'disasterCons.dart';

class SafetyOfficerSafeOrNot extends StatefulWidget {
  @override
  _SafetyOfficerSafeOrNotState createState() => _SafetyOfficerSafeOrNotState();
}

class _SafetyOfficerSafeOrNotState extends State<SafetyOfficerSafeOrNot> {


  List data;
  List<SafeOrUnsafeFetch> _safeOrNot;
  bool _loading;
  String id,respondersID,officerID;
  String status;
  String usersName;
  String solvedAt;
  String _currentValue='ALL';
  @override
  void initState() {
    getResponders();
    getOfficerID();
    fetchData();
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


  Future<List<SafeOrUnsafeFetch>> fetchSafeOrUnsafe() async {
    try {
      final String jsonplaceholder = "${safeNotSafe}";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.body);

      if(response.statusCode == 200){
        final List<SafeOrUnsafeFetch> safeOrNot = usersFromJsons(response.body);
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
      Uri.parse('${safeNotSafe}${id}'),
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


  Widget _showMyDialog() {
    return AlertDialog(
      title: const Text('Filter'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ListBody(
              children: <Widget>[
//                    Icon(Icons.email,size: 24.0,),
                SizedBox(
                  height: 10.0,
                ),_buildFilter(),

              ],
            ),
          ],
        ),
      ),
      actions: <Widget>[

      ],
    );
  }



  Widget _buildFilter() {
    return DropdownButtonFormField(
      decoration: InputDecoration(
        hintText: "Report type*",
        contentPadding: EdgeInsets.all(10.0),
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(
            const Radius.circular(5.0),
          ),
        ),
      ),
      value: _currentValue,
      validator: (String value){
        if(value.isEmpty){
          'Please Select';
        }},
      onChanged: (String newValue) {
        setState(() {
          _currentValue = newValue;
        });
      },
      items: <String>[
        'I AM SAFE',
        'I AM NOT SAFE',
        'ALL'
      ].map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );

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

  void fetchData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    getResponders();
    getOfficerID();
    final response = await http.get(Uri.parse(
        '${disasterMode}'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(Uri.parse('${safeNotSafe}${respondersID!=null?respondersID:officerID!=null?officerID:''}'));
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: Text(
            "SAFE AND UNSAFE "
        ),
        centerTitle: true,
        actions: <Widget>[
          IconButton(onPressed: () {
            showDialog(
                context: context,
                builder: (_) {
                  return  _showMyDialog();
                });
          }, icon: Icon(Icons.filter_list))
        ],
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

                child: reports.status==_currentValue?
                Badge(
                  position:BadgePosition(top: 2,end: 4),
                  child: Card(
                    child:Column(children: <Widget>[
                      CustomListItemTwo(
                        announcementType: reports.status,
                        subject: reports.name,
                        message: reports.building + ' ' + reports.floor,
                        publishDate: reports.date,
                        publishTime: reports.time,
                        status: reports.status,

                      ),
                    ]),
                  ),
                ):reports.status==_currentValue ?Card(
                  child:Column(children: <Widget>[
                    CustomListItemTwo(
                      announcementType: reports.status,
                      subject: reports.name,
                      message: reports.building + ' ' + reports.floor,
                      publishDate: reports.date,
                      publishTime: reports.time,
                      status: reports.status,

                    ),
                  ]),
                ):_currentValue=='ALL'?

                reports.status =='RESOLVED' || reports.status == 'ATTENDED' ||reports.status == 'I AM SAFE'?
                Card(
                  child:Column(children: <Widget>[
                    CustomListItemTwo(
                      announcementType: reports.status,
                      subject: reports.name,
                      message: reports.building + ' ' + reports.floor,
                      publishDate: reports.date,
                      publishTime: reports.time,
                      status: reports.status,

                    ),
                  ]),
                ) :
                Badge(
                  position:BadgePosition(top: 2,end: 4),
                  child: Card(
                    child:Column(children: <Widget>[
                      CustomListItemTwo(
                        announcementType: reports.status,
                        subject: reports.name,
                        message: reports.building + ' ' + reports.floor,
                        publishDate: reports.date,
                        publishTime: reports.time,
                        status: reports.status,

                      ),
                    ]),
                  ),
                )

                    :Container(),
                secondaryActions: <Widget>[
                  IconSlideAction(
                    caption: 'Mark as safe',
                    color: Colors.green,
                    icon: Icons.check_circle,
                    onTap: (){
                      id = reports.id;
                      status = "I AM SAFE";
                      solvedAt= date()+' '+time();
                      update(status,usersName,solvedAt);
                      print(reports.id);

                    },
                  ),
                  IconSlideAction(
                    caption: 'Requires Attention',
                    color: Colors.red,
                    icon: Icons.warning,
                    onTap: (){
                      id = reports.id;
                      status = "REQUIRES ATTENTION";
                      solvedAt="";
                      update(status,usersName,solvedAt);
                      print(reports.id);

                    },
                  ),
                  IconSlideAction(
                    caption: 'Attended',
                    color: Colors.yellow,
                    icon: MyFlutterApp.directions_run,
                    onTap: () {
                      id = reports.id;
                      status = "ATTENDED";
                      solvedAt = "";
                      update(status, usersName, solvedAt);
                      print(reports.id);
                      print('Chotto matte kudasai');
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
              padding: const EdgeInsets.fromLTRB(10, 20, 5, 10),
              child: Container(
                width: MediaQuery.of(context).size.width*0.4,
                height: MediaQuery.of(context).size.height/15,
                decoration: BoxDecoration(
                  color:  (widget.status=="I AM SAFE"?Colors.green:widget.status=="I AM NOT SAFE"?Colors.red:widget.status=="ATTENDED"?Color(0xFFF9A826):Colors.red),
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20.0),
                      bottomRight: Radius.circular(20.0),
                      topLeft: Radius.circular(20.0),
                      bottomLeft: Radius.circular(20.0)),

                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(widget.status,maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(color: Colors.white,fontSize:MediaQuery.of(context).size.height/50, )),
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
          flex: 4,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  widget.announcementType,
                  maxLines: 3,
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
                  maxLines: 3,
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
                  maxLines: 3,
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
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12.0,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

