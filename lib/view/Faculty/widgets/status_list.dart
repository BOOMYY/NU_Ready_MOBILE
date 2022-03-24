import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Faculty/widgets/status_listCard.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/Profile/profClass.dart';
import 'package:nu_ready/view/Profile/studentClass.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../../constanst.dart';

class StatusList extends StatefulWidget {
  @override
  _StatusListState createState() => _StatusListState();
}

class _StatusListState extends State<StatusList> {

  List data;
  bool _loading;

  List<StudentClassFetch> _studentClassData;
  List<ProfClassFetch> _allClass;
  String id;
  String fullname = "Steeeeeve";
  String empID;
  String currentClass;


  Future<Null> getFacultyUserID()async {

    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id =prefs.getString("ids");
      fullname = prefs.getString("fullname");
      empID = prefs.getString("empID");
    });
    print(fullname);
    print(id);
    print(empID);
  }

  String date() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat('MMM-dd-yyyy').format(now);
    print(formatDate);
    return formatDate.toString();
  }


  void fetchDisasterData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    getFacultyUserID();
    final response = await http.get(Uri.parse(
        '${disasterMode}'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(Uri.parse('${safeNotSafe}${id}'));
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

  void initState() {
    super.initState();
    fetchDisasterData();
    getFacultyUserID();
    getAllClass().then((val) {
      setState(() {
        _allClass = val;
      });
    }).whenComplete(() => {
      getCurrentClass().then((value) => {
        print(value),
        setState(() => {
          currentClass = value,
          print('Current Class Id : ${currentClass}'),
        getStudentClassData().then((val) {
          setState(() {
            _studentClassData = val;
            print("ANDITO DAW SI MIKE ${_studentClassData}");

          });
        })
        })
      })
    });
  }


  Future<List<ProfClassFetch>> getAllClass() async {
    try {
    final response = await http.get(
      Uri.parse('${profClassList}'),
    );
    if(200 == response.statusCode){
      final List<ProfClassFetch> classFetch = profClassFromJson(response.body);
      return classFetch;
    } else{
      return List<ProfClassFetch>();
    }
    }catch(e){
  return List<ProfClassFetch>();
  }
  }

  Future<String> getCurrentClass() async {
    bool match;
    String classId;
    for(int i= 0 ; i < _allClass.length; i++) {
      if(_allClass[i].Instructor_id == empID){
        match = checkCurrentSchedule(_allClass[i].start,_allClass[i].end, _allClass[i].day.toUpperCase());
      if (match) {
        return classId = _allClass[i].class_Id;
      }
    }
    }
  }


  Future<List<StudentClassFetch>> getStudentClassData() async {

    try {
      Map data ={
        "class_id":"${currentClass}",
      };
      String body = json.encode(data);
      http.Response response = await http.post(Uri.parse(
          '${studClassList}getByClassId'),
        headers: {'Content-Type': 'application/json; charset=utf-8'},
        body: body,
      );
      print("RESPONSE BODY"+response.body);
      print(response.statusCode);
      if(200 == response.statusCode){
        print("asdoasnda");
        final List<StudentClassFetch> studentData = classFromJson(response.body);
        print(studentData);
        return studentData;
      } else{
        return List<StudentClassFetch>();
      }}catch(e){
      print(e);
      return List<StudentClassFetch>();

    }
  }

  bool checkCurrentSchedule(String startTime, String endTime, String day) {
    //NOTE: Time should be as given format only
    //10:00PM
    //10:00AM

    // 01:60PM ->13:60
    //Hrs:Min
    //if AM then its ok but if PM then? 12+time (12+10=22)

    //get Current day of thw week and format it
    var date = DateTime.now();
    var formattedDate = (DateFormat('EEEE').format(date)).toUpperCase();
    print((DateFormat('EEEE').format(date)).toUpperCase());

    print('INSIDE checkCurrentSchedule');

    TimeOfDay timeNow = TimeOfDay.now();
    String startHr = startTime.substring(0, 2);
    String startMin = startTime.substring(3, 5);
    String startAmPm = startTime.substring(5);
    TimeOfDay timeStart;
    if (startAmPm == "AM") {
      //am case
      if (startHr == "12") {
        //if 12AM then time is 00
        timeStart = TimeOfDay(hour: 00, minute: int.parse(startMin));
      } else {
        timeStart =
            TimeOfDay(hour: int.parse(startHr), minute: int.parse(startMin));
      }
    } else {
      //pm case
      if (startHr == "12") {
//if 12PM means as it is
        timeStart =
            TimeOfDay(hour: int.parse(startHr), minute: int.parse(startMin));
      } else {
//add +12 to conv time to 24hr format
        timeStart =
            TimeOfDay(hour: int.parse(startHr) + 12, minute: int.parse(startMin));
      }
    }

    String endHr = endTime.substring(0, 2);
    String endMin = endTime.substring(3, 5);
    String endAmPm = endTime.substring(5);

    TimeOfDay timeClose;

    if (endAmPm == "AM") {
      //am case
      if (endHr == "12") {
        timeClose = TimeOfDay(hour: 0, minute: int.parse(endMin));
      } else {
        timeClose =
            TimeOfDay(hour: int.parse(endHr), minute: int.parse(endMin));
      }
    } else {
      //pm case
      if (endHr == "12") {
        timeClose =
            TimeOfDay(hour: int.parse(endHr), minute: int.parse(endMin));
      } else {
        timeClose = TimeOfDay(
            hour: int.parse(endHr) + 12, minute: int.parse(endMin));
      }
    }
    print("otid"+ formattedDate);
    print("TIME NOW"+timeNow.toString());
    int nowInMinutes = timeNow.hour * 60 + timeNow.minute;
    int startTimeInMinutes = timeStart.hour * 60 + timeStart.minute;
    int endTimeInMinutes = timeClose.hour * 60 + timeClose.minute;

//handling day change ie pm to am
    if ((endTimeInMinutes - startTimeInMinutes) < 0) {
      endTimeInMinutes = endTimeInMinutes + 1440;
      if (nowInMinutes >= 0 && nowInMinutes < startTimeInMinutes) {
        nowInMinutes = nowInMinutes + 1440;
      }
      if ((startTimeInMinutes <= nowInMinutes &&
          nowInMinutes < endTimeInMinutes) && (formattedDate == day)) {
        return true;
      }
    } else if ((startTimeInMinutes <= nowInMinutes &&
        nowInMinutes < endTimeInMinutes) && (formattedDate == day)) {
      return true;
    }
    return false;

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(
        color: Colors.white,
        child: ListView.builder(
          itemCount: null == _studentClassData ? 0 : _studentClassData.length,
          itemBuilder: (context, index) {
            StudentClassFetch data = _studentClassData[index];
              // ignore: missing_return

              return StudentListCard(data.student_id, data.class_id);
            },
        ),
      ),
    );
  }
}


