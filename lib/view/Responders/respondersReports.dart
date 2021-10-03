import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Responders/reportsFetching.dart';
import 'package:http/http.dart' as http ;
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:nu_ready/view/my_flutter_app_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

class reportsPage extends StatefulWidget {
  @override
  _reportsPageState createState() => _reportsPageState();
}

class _reportsPageState extends State<reportsPage> {
  List data;
  List<ReportsFetch> _reports;
  bool _loading;
  String id;
  String status;
  @override
  void initState() {
    super.initState();
    _loading = true;
    fetchAnnouncement().then((reports) {
      setState(() {
        _reports = reports;
        _loading = false;
      });
    });
  }
  Future<List<ReportsFetch>> fetchAnnouncement() async {
    try {
      final String jsonplaceholder = "http://192.168.254.198:3000/report";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.body);

      if(200 == response.statusCode){
        final List<ReportsFetch> announce = usersFromJson(response.body);
        return announce;
      } else{
        return List<ReportsFetch>();
      }}catch(e){
      return List<ReportsFetch>();
    }
  }
  Future<Null> _refreshAnnouncement() async {
    return fetchAnnouncement().then((reports) {
      setState(() {
        _reports = reports;
        _loading = false;
      });
    });
  }

  Future<ReportsFetch> update(status) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    Map data = {
      "status": status,
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('http://192.168.254.198:3000/report/${id}'),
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
          "SOS Request List"
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _refreshAnnouncement,
        child: Container(
          child: _reports?.isEmpty??true?
              Center(
                child: SingleChildScrollView(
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
              ):ListView.builder(
              itemCount: null==_reports?0:_reports.length,
              itemBuilder: (context, index){
                ReportsFetch reports = _reports[index];
                print(reports.ID);
                print(reports.id);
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
                            announcementType: reports.possibleReport,
                            subject: reports.name,
                            message: reports.building+' '+reports.floor,
                            publishDate: reports.date,
                            publishTime: reports.time,
                            status: reports.status,
                          ),]
                    ),
                  ),
                  secondaryActions:<Widget>[
                    IconSlideAction(
                      caption: 'Solved',
                      color: Colors.green,
                      icon: Icons.check_circle,
                      onTap: (){
                        id = reports.id;
                        status = "Solved";
                        update(status);
                        print(reports.id);
                        print('Anata no daijōbu');
                      },
                    ),
                    IconSlideAction(
                      caption: 'Warning',
                      color: Colors.red,
                      icon: IconData(59083, fontFamily: 'MaterialIcons'),
                      onTap: (){
                        id = reports.id;
                        status = "Warning";
                        update(status);
                        print(reports.id);
                        print('Omae wa mou shinderu');
                      },
                    ),
                    IconSlideAction(
                      caption: 'On-Going',
                      color: Colors.yellow,
                      icon:  MyFlutterApp.directions_run,
                      onTap: (){
                        id = reports.id;
                        status = "Ongoing";
                        update(status);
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
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  width: 100,
                  height: 30,
                  decoration: BoxDecoration(
                    color:  (widget.status=="Solved"?Colors.green:widget.status=="Ongoing"?Colors.yellow:Colors.red),
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20.0),
                        bottomRight: Radius.circular(20.0),
                        topLeft: Radius.circular(20.0),
                        bottomLeft: Radius.circular(20.0)),

                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(widget.status,style: TextStyle(color: Colors.black),),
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

