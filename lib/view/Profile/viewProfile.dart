import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ViewProfile extends StatefulWidget {
  @override
  _ViewProfileState createState() => _ViewProfileState();
}

class _ViewProfileState extends State<ViewProfile> {

  String id;
  String name = "Steeeeeve";
  String studentNo = "xxx";
  String section = "inf";

  Future<Null> getUserID()async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id =prefs.getString("id");
      name = prefs.getString("name");
      studentNo = prefs.getString("studentNo");
      section = prefs.getString("sectionMo");
    });
    print(section);
  }

  @override
  void initState() {
    super.initState();
    getUserID();

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("PROFILE"),
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(10),
          child: Center(
              child: Column(
                children: <Widget>[
                  CircleAvatar(
  //              TODO DITO YUNG IMAGE
                    backgroundImage: NetworkImage("https://i.pinimg.com/originals/f9/ee/d8/f9eed84134054f2cbe12f5a1365f57c5.jpg"),
                    backgroundColor: Colors.black,
                    radius: 60,
                  ),
                  SizedBox(height: 15,),
                  Container(
                    width: 300,
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white30),
                        ),
                        isDense: true,
                          contentPadding: EdgeInsets.all(8),
                          labelText: name
                      ),
                    ),
                  ),
                  SizedBox(height: 15,),
                  Container(
                    width: 300,
                    child: TextField(
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white30),
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.all(8),
                          labelText: studentNo
                      ),
                    ),
                  ),
                  SizedBox(height: 15,),
                  Container(
                    width: 300,
                    child: TextField(
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white30),
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.all(8),
                          labelText: section
                      ),
                    ),
                  ),
                  SizedBox(height: 15,),
                  Container(
                    width: 300,
                    child: TextField(
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white30),
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.all(8),
                          labelText: section
                      ),
                    ),
                  ),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: <Widget>[
                        Container(
                          width: 120,
                          child: ElevatedButton(onPressed: (){

                          }, child: Text('Cancel',style: TextStyle(color: Colors.black),),
                              style: ElevatedButton.styleFrom(
                                primary: Colors.white,
                                side: BorderSide(color: kPrimaryColor),
                              )),
                        ),
                        Container(
                          width: 120,
                          child: ElevatedButton(onPressed: (){

                          }, child: Text('Save'),
                              style: ElevatedButton.styleFrom(
                                primary: kPrimaryColor,
                              )),
                        ),
                      ],
                    ),
                  )
                  ],
              ),
          ),
        ),
      ),
    );
  }
}
