import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Responders/reportsFetching.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:nu_ready/view/my_flutter_app_icons.dart';
import 'package:nu_ready/view/report/widgets/report.dart';
import 'package:shared_preferences/shared_preferences.dart';

class reportsPage extends StatefulWidget {
  String building,flr;
  reportsPage({this.building,this.flr});
  @override
  _reportsPageState createState() => _reportsPageState();
}

class _reportsPageState extends State<reportsPage> {
  List data;
  List<ReportsFetch> _reports;
  bool _loading;
  String id;
  String status;
  String names;
  String solvedAt;
  String _currentValue='ALL';
  String _currentValues='Hazard';
  @override
  void initState() {
    print("IM HERE");
    print(_currentValue);
    getUserName();
    super.initState();
    fetchReport().then((reports) {
      setState(() {
        _reports = reports;
        _loading = false;
        _currentValue;
        _currentValues;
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
      names = prefs.getString("fullname");
      if (names == null) {
        names = prefs.getString("name");
      } else if (names == null) {
        names = prefs.getString("");
      }
    });
    print("im here" + names.toString());
  }

  Future<List<ReportsFetch>> fetchReport() async {
    try {
      final String jsonplaceholder = "http://192.168.1.6:3000/report";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print("hey:" + response.body);

      if (200 == response.statusCode) {
        final List<ReportsFetch> announce = usersFromJson(response.body);
        return announce;
      } else {
        return List<ReportsFetch>();
      }
    } catch (e) {
      return List<ReportsFetch>();
    }
  }

  Future<Null> _refreshAnnouncement() async {
    return fetchReport().then((reports) {
      setState(() {
        _reports = reports;
        _loading = false;
      });
    });
  }

  Future<ReportsFetch> updates(status, names, solvedAt) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    Map data = {
      "status": status,
      "responder": names,
      "solvedAt": solvedAt,
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('http://192.168.1.6:3000/report/${id}'),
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
        'NOT YET ATTENDED',
        'NEED ATTENTION',
        'RESOLVED',
        'ATTENDED',
        'ALL'
      ].map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );

  }

  Widget _buildBuilding() {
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
      value: _currentValues,
      validator: (String value){
        if(value.isEmpty){
          'Please Select';
        }},
      onChanged: (String newValue) {
        setState(() {
          _currentValues = newValue;
        });
      },
      items: <String>[
        'Hazard',
        'Accident/Incident',
      ].map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );

  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: Text("Reports List"),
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
          child: _reports?.isEmpty ?? true
              ? Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Image.asset(
                          'assets/images/1/just_empty.png',
                          height: 250,
                          width: 250,
                        ),
                        Text(
                          "Nothing to show here",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),
                        Text(
                          "it seems empty, try to comeback later",
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: null == _reports ? 0 : _reports.length,
                  itemBuilder: (context, index) {
                    ReportsFetch reports = _reports[index];
                    print(reports.ID);
                    print(reports.id);
                    print(_currentValues);
                      return Slidable(
                        actionPane: SlidableDrawerActionPane(),
                        child:reports.status==_currentValue?Card(
                          child:Column(children: <Widget>[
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
                              message: reports.building + ' ' + reports.floor,
                              publishDate: reports.date,
                              publishTime: reports.time,
                              status: reports.status,
                              report: reports.report,
                            ),
                          ]),
                        ):reports.status==_currentValue ?Card(
                          child:Column(children: <Widget>[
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
                              message: reports.building + ' ' + reports.floor,
                              publishDate: reports.date,
                              publishTime: reports.time,
                              status: reports.status,
                              report: reports.report,
                            ),
                          ]),
                        ):_currentValue=='ALL'?Card(
                          child:Column(children: <Widget>[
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
                              message: reports.building + ' ' + reports.floor,
                              publishDate: reports.date,
                              publishTime: reports.time,
                              status: reports.status,
                              report: reports.report,
                            ),
                          ]),
                        ):Container(),
                        secondaryActions: <Widget>[
                          IconSlideAction(
                            caption: 'Resolved',
                            color: Colors.green,
                            icon: Icons.check_circle,
                            onTap: () {
                              print(names);
                              id = reports.id;
                              status = "RESOLVED";
                              solvedAt = date() + ' ' + time();
                              updates(status, names, solvedAt);
                              print(reports.id);

                            },
                          ),
                          IconSlideAction(
                            caption: 'Need Attention',
                            color: Colors.red,
                            icon: IconData(59083, fontFamily: 'MaterialIcons'),
                            onTap: () {
                              id = reports.id;
                              status = "NEED ATTENTION";
                              solvedAt = "";
                              updates(status, names, solvedAt);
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
                              updates(status, names, solvedAt);
                              print(reports.id);

                            },
                          ),
                        ],
                      );
                    }
                ),
        ),
      ),
    );
  }
}

class CustomListItemTwo extends StatefulWidget {
  CustomListItemTwo(
      {Key key,
//    this.thumbnail,
      this.announcementType,
      this.subject,
      this.message,
      this.publishDate,
      this.publishTime,
      this.status,
      this.report})
      : super(key: key);

//  final Widget thumbnail;
  final String announcementType;
  final String subject;
  final String message;
  final String publishDate;
  final String publishTime;
  final String status;
  final String report;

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
                  report: widget.report,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                width: 130,
                height: 30,
                decoration: BoxDecoration(
                  color: (widget.status == "RESOLVED"
                      ? Colors.green
                      : widget.status == "NEED ATTENTION"
                          ? Colors.red
                          : widget.status == "NOT YET ATTENDED"
                              ? Colors.grey
                              : widget.status == "ATTENDED"
                                  ? Color(0xFFF9A826)
                                  : Colors.red),
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20.0),
                      bottomRight: Radius.circular(20.0),
                      topLeft: Radius.circular(20.0),
                      bottomLeft: Radius.circular(20.0)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.status,
                      style: TextStyle(color: Colors.white),
                    ),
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
  const _ArticleDescription(
      {Key key,
      this.announcementType,
      this.subject,
      this.message,
      this.publishDate,
      this.publishTime,
      this.report})
      : super(key: key);

  final String announcementType;
  final String subject;
  final String message;
  final String publishDate;
  final String publishTime;
  final String report;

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
                Text(
                  widget.report,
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
