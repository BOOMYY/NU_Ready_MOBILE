import 'package:flutter/material.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:http/http.dart' as http;

class Verify_Students extends StatefulWidget {


  @override
  _Verify_StudentsState createState() => _Verify_StudentsState();
}

class _Verify_StudentsState extends State<Verify_Students> {
  List data;

  List<StudentFetch> _users;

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

  Future<List<StudentFetch>> fetchAlbum() async {
    try {
      final String jsonplaceholder = "http://192.168.254.198:4000/users";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.body);

      if(200 == response.statusCode){
        final List<StudentFetch> announce = studentFromJson(response.body);
        return announce;
      } else{
        return List<StudentFetch>();
      }}catch(e){
      return List<StudentFetch>();
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(
        color: Colors.white,
        child: ListView.builder(
          itemCount: null == _users ? 0 : _users.length,
          itemBuilder: (context, index) {
            StudentFetch user = _users[index];
            if(user.college == "INF183") {
              return Card(
                  color: Colors.white,
                  margin: EdgeInsets.symmetric(
                      vertical: 10.0, horizontal: 20.0),
                  child: ListTile(
                    title: Text("${user.fname} ${user.lname}",
                        style: TextStyle(color: Colors.black)),
                    subtitle: Text(
                        user.college, style: TextStyle(color: Colors.black))
                    ,

                  ));
            }},
        ),
      ),
    );
  }
}

