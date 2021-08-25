import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class Status_List extends StatefulWidget {
  @override
  _Status_ListState createState() => _Status_ListState();
}

class _Status_ListState extends State<Status_List> {

  List data;
  bool _loading;

  List<StudentFetch> _users;
  String id;
  String fullname = "Steeeeeve";
  String empID;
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

  void initState() {
    super.initState();
    _loading = true;
    getFacultyUserID();
    fetchAlbum().then((users) {
      setState(() {
        _users = users;
        _loading = false;
      });
    });
  }


  Future<List<StudentFetch>> fetchAlbum() async {
    try {
      final String jsonplaceholder = "http://192.168.254.198:3000/users";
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
            if(user.section == "rawrswrawrs") {
              return Card(
                  color: Colors.white,
                  margin: EdgeInsets.symmetric(
                      vertical: 10.0, horizontal: 20.0),
                  child: Column(
                    children: <Widget>[
                      ListTile(
                        title: Text("${user.fname} ${user.lname}",
                            style: TextStyle(color: Colors.black)),
                        subtitle: Text(
                            user.section, style: TextStyle(color: Colors.black))
                        ,
                      ),
                      ButtonBar(
                        alignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                             ElevatedButton.icon(
                             icon: Icon(Icons.send),
                              label: Text('MARK AS SAFE'),
                              style: ElevatedButton.styleFrom(
                              primary: kPrimaryColor,
                              shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(15)))
                              ),onPressed:
                              () {

                              }),
                              ElevatedButton.icon(
                              icon: Icon(Icons.send),
                              label: Text('REQUIRES ATTENTION'),
                              style: ElevatedButton.styleFrom(
                                  primary: kPrimaryColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(15)))
                              ),onPressed:
                              () {
                          }),
                        ],
                      )
                    ],
                  ));
            }},
        ),
      ),
    );
  }
}


