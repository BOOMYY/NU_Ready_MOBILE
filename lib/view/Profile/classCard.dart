import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nu_ready/view/Profile/profClass.dart';
import 'package:nu_ready/view/Profile/studentClass.dart';

class ClassCard extends StatefulWidget {
  String student_id, class_id;

  ClassCard(this.student_id, this.class_id);

  @override
  _ClassCardState createState()  {
    return _ClassCardState(student_id,class_id);}
}

class _ClassCardState extends State<ClassCard> {

  String student_id, class_id;
  ProfClassFetch profClassData;
  String instructor_name, section, start, end;

  _ClassCardState(this.student_id, this.class_id);

  Widget get classCard{
    return
      new GestureDetector(
//          onTap: (){
//            Navigator.push(
//                context,MaterialPageRoute(builder: (context) => ChatScreen(name, conversationID,currentUser)));
//          },
          child:Card(
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    ListTile(
                      leading: const Icon(Icons.access_time),
                      title: Text('${instructor_name}'),
                      subtitle: Text('${section} | ${start} - ${end}'),
                    ),
                  ])
          ));
  }


  Future<ProfClassFetch> fetchClassData() async {
    final response = await http.get(
        Uri.parse('http://192.168.1.6:3000/profClass/${class_id}'));

    ProfClassFetch classData = ProfClassFetch.fromJson(json.decode(response.body));
    if (response.statusCode == 200) {
      return classData;
    } else{

    }
  }

  void initState() {
    super.initState();
    fetchClassData().then((profClassData){
      setState(() {
        this.profClassData = profClassData;
        this.instructor_name = profClassData.Instructor_name;
        this.section = profClassData.section;
        this.start = profClassData.start;
        this.end = profClassData.end;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return new Container(
      child: classCard,
    );
  }

}