import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:nu_ready/view/SafetyOfficer/announcement.dart';
import 'package:http/http.dart' as http;

class announcementPage extends StatefulWidget {
  @override
  _announcementPageState createState() => _announcementPageState();
}

class _announcementPageState extends State<announcementPage> {
  List data;
  List<AnnouncementFetch> _users;
  bool _loading;

  @override
  void initState() {
    super.initState();
    _loading = true;
      fetchAlbum().then((users) {
      setState(() {
        _users = users;
        _loading = false;
      });
    });
  }
  Future<List<AnnouncementFetch>> fetchAlbum() async {
    try {
    final String jsonplaceholder = "http://192.168.254.198:4000/announcement";
    final response = await http.get(jsonplaceholder);
    print(response.body);

    if(200 == response.statusCode){
      final List<AnnouncementFetch> announce = usersFromJson(response.body);
      return announce;
    } else{
      return List<AnnouncementFetch>();
    }}catch(e){
      return List<AnnouncementFetch>();
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(
        color: Colors.white,
        child: ListView.builder(
          itemCount: null == _users ? 0 : _users.length,
          itemBuilder: (context, index) {
            AnnouncementFetch user = _users[index];
            return Card(
                  color: (user.severity == 'EXTREMELY SEVERE' ? Colors.red : user.severity == 'MILD SEVERE' ? Colors.yellow : Colors.white),
                  margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
                  child: ListTile(
                  title: (user.severity == 'EXTREMELY SEVERE' ? Text(user.message,style: TextStyle(color: Colors.white)) : Text(user.message,style: TextStyle(color: Colors.black),
                  )),
                  subtitle: (user.severity == 'EXTREMELY SEVERE' ? Text(user.severity,style: TextStyle(color: Colors.white)) : Text(user.severity,style: TextStyle(color: Colors.black),
                  )),
                  trailing: Icon(Icons.house),
            ));
          },
        ),
      ),
    );
  }
}
