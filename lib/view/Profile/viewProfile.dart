import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'shared/curved.dart';

class ViewProfile extends StatefulWidget {
  @override
  _ViewProfileState createState() => _ViewProfileState();
}

class _ViewProfileState extends State<ViewProfile> {
  String id;
  String name = "Steeeeeve";
  String studentNo = "xxx";
  String section = "inf";
  String adviser = "ss";
  Student student = Student('', '', 0, '', '', '', '', '');
  File _pickedimage;
  final picker = ImagePicker();

  Future getImages() async {
    var pickedFile = await picker.getImage(source: ImageSource.gallery);
    setState(() {
      if (pickedFile != null) {
        _pickedimage = File(pickedFile.path);
      } else {
        print('No image selected.');
      }
    });
  }

  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("id");
      name = prefs.getString("name");
      studentNo = prefs.getString("studentNo");
      section = prefs.getString("sectionMo");
      adviser = prefs.getString("adviser");
    });
    print(section);
  }

  Future<Student> updateSection(String section) async {
    Map data = {
      "college": student.college,
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('http://192.168.254.198:4000/users/${id}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    SharedPreferences prefs = await SharedPreferences.getInstance();

    if (response.body != null) {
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
            padding: EdgeInsets.all(5),
            child: Center(
              child: Column(children: <Widget>[
                Stack(alignment: Alignment.center, children: [
//                  CustomPaint(
//                    child: Container(
//                      width: MediaQuery.of(context).size.width,
//                      height: MediaQuery.of(context).size.height,
//                    ),
//                    painter: HeaderCurvedContainer(),
//                  ),
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 30, horizontal: 30),
                    child: CircleAvatar(
                      radius: 71,
                      backgroundColor: kPrimaryColor,
                      child: CircleAvatar(
                        radius: 65,
                        backgroundColor: kPrimaryColor,
                        backgroundImage: _pickedimage == null
                            ? null
                            : FileImage(_pickedimage),
                      ),
                    ),
                  ),
                  Positioned(
                      top: 120,
                      left: 110,
                      child: InkWell(
                        onTap: getImages,
                        child: RawMaterialButton(
                          elevation: 10,
                          fillColor: Colors.amber,
                          child: Icon(Icons.add_a_photo),
                          padding: EdgeInsets.all(15.0),
                          shape: CircleBorder(),
                        ),
                      )),
                ]),
                SizedBox(
                  height: 15,
                ),
                Container(
                  width: 300,
                  child: TextField(
                    decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 10.0),
                        border: OutlineInputBorder(
                          borderRadius: const BorderRadius.all(
                            const Radius.circular(4.0),
                          ),
                        ),
                        isDense: false,
                        labelText: name),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Container(
                  width: 300,
                  child: TextField(
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white30),
                        ),
                        isDense: false,
                        contentPadding: EdgeInsets.all(8),
                        labelText: studentNo),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Container(
                  width: 300,
                  child: TextFormField(
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white30),
                        ),
                        isDense: false,
                        contentPadding: EdgeInsets.all(8),
                        labelText: section),
                    onChanged: (val) {
                      setState(() {
                        student.college = val;
                      });
                    },
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Container(
                  width: 300,
                  child: TextField(
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white30),
                        ),
                        isDense: false,
                        contentPadding: EdgeInsets.all(8),
                        labelText: adviser),
                  ),
                ),
                SizedBox(
                  height: 10.0,
                ),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        width: 120,
                        child: ElevatedButton(
                            onPressed: () {},
                            child: Text(
                              'Cancel',
                              style: TextStyle(color: Colors.black),
                            ),
                            style: ElevatedButton.styleFrom(
                              primary: Colors.white,
                              side: BorderSide(color: kPrimaryColor),
                            )),
                      ),
                      SizedBox(
                        width: 60.0,
                      ),
                      Container(
                        width: 120,
                        child: ElevatedButton(
                            onPressed: () {
                              updateSection(section);
                            },
                            child: Text('Save'),
                            style: ElevatedButton.styleFrom(
                              primary: kPrimaryColor,
                            )),
                      ),
                    ],
                  ),
                )
              ]),
            ),
          ),
        ));
  }
}
