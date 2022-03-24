import 'dart:convert';
import 'dart:io' as Io;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../constanst.dart';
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
  String college;
  int contact;
  String img = null;
  Student student = Student('', '', 0, '', '', '', '', '', '', '');
  var _pickedimage;

  final picker = ImagePicker();

  String base64Image = "";
  String imgString = null;

  void imageToBase64() async {
    List<int> imageBytes = await _pickedimage.readAsBytes();
    base64Image = base64Encode(imageBytes);
    imgString = base64Image;
    print(base64Image.substring(0, 100));
    print("SUBSTRINGGGGGGGGGGGGGGGGGGGGGGG" + imgString.substring(0, 100));
  }

  Uint8List bytesImage;
  Image decodedImage = null;

  Image base64ToImage(String img) {
    print(img);
    String imgString = img;
    bytesImage = Base64Decoder().convert(imgString);
    return Image.memory(bytesImage);
  }

  SharedPreferences prefs;
  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("id");
      name = prefs.getString("name");
      studentNo = prefs.getString("studentNo");
      college = prefs.getString("sectionMo");
      adviser = prefs.getString("adviser");
      img = prefs.getString("imahe");
      contact = prefs.getInt("contact");
    });
    print(college);
  }

  void fetchDisasterData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    getUserID();
    final response = await http.get(Uri.parse('${disasterMode}'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(Uri.parse('${safeNotSafe}${id}'));
    print(disaster.disaster);
    print("pumpasok sa safe.body ${safe.body.contains(date())}");
    print(prefs.getBool('one'));
    if (response.statusCode == 200) {
      print("ditoooooooooo pumapasok");
      if (disaster.disaster == true && (!safe.body.contains(date()))) {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          await showDialog<String>(
            barrierDismissible: false,
            context: context,
            builder: (BuildContext context) => new safeUnsafe(),
          );
        });
      } else {}
    }
  }

  String date() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat('MMM-dd-yyyy').format(now);
    print(formatDate);
    return formatDate.toString();
  }

  Future<Null> _refreshAnnouncement() async {
    return getUserID();
  }

  @override
  void initState() {
    super.initState();
    getUserID();
    fetchDisasterData();
    print("IMGGGG" + img.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
//        appBar: AppBar(
//          centerTitle: true,
//          title: Text("PROFILE"),
//          automaticallyImplyLeading: false,
//          backgroundColor: kPrimaryColor,
//          actions: <Widget>[
//            IconButton(
//              icon: Icon(
//                Icons.border_color_outlined,
//                color: Colors.black,
//              ),
//              onPressed: () {
//                showDialog(
//                  barrierDismissible: false,
//                    context: context,
//                    builder: (BuildContext context) {
//                      return updateDialog();
//                    }).then((_) => setState((){
//                      getUserID();
//                }));
//              },
//            )
//          ],
//        ),
        body: RefreshIndicator(
      onRefresh: _refreshAnnouncement,
      child: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(5),
          child: Center(
            child: Column(children: <Widget>[
              Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blueAccent, width: 4),
                  ),
                  child: img == null || img == ""
                      ? Image(
                          image: AssetImage('assets/images/no.png'),
                          width: 150,
                          height: 150,
                        )
                      : InteractiveViewer(child: base64ToImage(img))),
              SizedBox(
                height: 15,
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(width: 70, child: Text('Name')),
                    Container(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: TextField(
                        enabled: false,
                        decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 10.0, horizontal: 10.0),
                            border: OutlineInputBorder(
                              borderRadius: const BorderRadius.all(
                                const Radius.circular(4.0),
                              ),
                            ),
                            isDense: false,
                            labelText: name,
                            labelStyle: TextStyle(color: Colors.black)),
                      ),
                    ),
                  ]),
              SizedBox(
                height: 15,
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(width: 70, child: Text('Student no.')),
                    Container(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: TextField(
                        enabled: false,
                        decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 10.0, horizontal: 10.0),
                            border: OutlineInputBorder(
                              borderRadius: const BorderRadius.all(
                                const Radius.circular(4.0),
                              ),
                            ),
                            isDense: false,
                            labelText: studentNo,
                            labelStyle: TextStyle(color: Colors.black)),
                      ),
                    ),
                  ]),
              SizedBox(
                height: 15,
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(width: 70, child: Text('Section')),
                    Container(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: TextField(
                        enabled: false,
                        decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 10.0, horizontal: 10.0),
                            border: OutlineInputBorder(
                              borderRadius: const BorderRadius.all(
                                const Radius.circular(4.0),
                              ),
                            ),
                            isDense: false,
                            labelText: college,
                            labelStyle: TextStyle(color: Colors.black)),
                      ),
                    ),
                  ]),
              SizedBox(
                height: 15,
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(width: 70, child: Text('Contact')),
                    Container(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: TextField(
                        enabled: false,
                        decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 10.0, horizontal: 10.0),
                            border: OutlineInputBorder(
                              borderRadius: const BorderRadius.all(
                                const Radius.circular(4.0),
                              ),
                            ),
                            isDense: false,
                            labelText: contact.toString(),
                            labelStyle: TextStyle(color: Colors.black)),
                      ),
                    ),
                  ]),
              SizedBox(
                height: 10.0,
              ),
            ]),
          ),
        ),
      ),
    ));
  }
}

class updateDialog extends StatefulWidget {
  @override
  _updateDialogState createState() => _updateDialogState();
}

class _updateDialogState extends State<updateDialog> {
  GlobalKey<FormState> _formKeys = GlobalKey<FormState>();
  TextEditingController _contactController = new TextEditingController();
  String id;
  String name = "Steeeeeve";
  String studentNo = "xxx";
  String section = "inf";
  String adviser = "ss";
  String img = null;
  int contact;
  Student student = Student('', '', 0, '', '', '', '', '', '', '');
  var _pickedimage;
  final picker = ImagePicker();

  String base64Image = "";
  String imgString = null;
  void imageToBase64() async {
    List<int> imageBytes = await _pickedimage.readAsBytes();
    base64Image = base64Encode(imageBytes);
    imgString = base64Image;
    print(base64Image.substring(0, 100));
    print("SUBSTRINGGGGGGGGGGGGGGGGGGGGGGG" + imgString.substring(0, 100));
  }

  Future getImages() async {
    var pickedFile = await picker.getImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxHeight: 1280,
        maxWidth: 720);
    setState(() {
      if (pickedFile != null) {
        _pickedimage = Io.File(pickedFile.path);
        print(_pickedimage);
      } else {
        print('No image selected.');
      }
    });
    imageToBase64();
  }

  SharedPreferences prefs;

  String date() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat('MMM-dd-yyyy').format(now);
    print(formatDate);
    return formatDate.toString();
  }

  Future<Null> getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("id");
      //Uint8List profile = base64.decode(prefs.getString("imahe"));
    });
    print("Hello there${id}");
  }

  void fetchData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    getUserID();
    final response = await http.get(Uri.parse(
        'https://nureadyserver.herokuapp.com/disasterMode/618ab0b06006b70870a05c1b'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(
        Uri.parse('https://nureadyserver.herokuapp.com/safeNotsafe/${id}'));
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
            builder: (BuildContext context) => new safeUnsafe(),
          );
        });
      } else {}
    }
  }

  Uint8List bytesImage;

  Image decodedImage = null;

  Image base64ToImage(String img) {
    print(img);
    String imgString = img;
    bytesImage = Base64Decoder().convert(imgString);
    return Image.memory(bytesImage);
  }

  Future<Student> update(String img, contact) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    Map data = {
      "contact": contact,
      "img": img,
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('https://nureadyserver.herokuapp.com/users/${id}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    print(img);
    if (response.statusCode == 200) {
      Fluttertoast.showToast(
          msg: "Updated Successfully pull to refresh to see changes",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
      _prefs.setString("imahe", img);
      _prefs.setInt("contact", contact);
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
    fetchData();
    print("IMGGGG" + img.toString());
  }

  Future<void> _showMyDialogNoImage() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Update?'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListBody(
                  children: const <Widget>[
//                    Icon(Icons.email,size: 24.0,),
                    SizedBox(
                      height: 10.0,
                    ),
                    Text(
                        'You did not select any image are you sure you want to update?'),
                  ],
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Update'),
              onPressed: () async {
                update(imgString, contact);
                Navigator.of(context).pop();
                _contactController.clear();
                setState(() {
                  _pickedimage = null;
                });
              },
            ),
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Future<void> _showMyDialog() async {
      return showDialog<void>(
        context: context,
        barrierDismissible: false, // user must tap button!
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Update?'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ListBody(
                    children: const <Widget>[
//                    Icon(Icons.email,size: 24.0,),
                      SizedBox(
                        height: 10.0,
                      ),
                      Text('Are you sure you want to update?'),
                    ],
                  ),
                ],
              ),
            ),
            actions: <Widget>[
              TextButton(
                child: const Text('Update'),
                onPressed: () async {
                  update(imgString, contact);
                  Navigator.of(context).pop();
                  _contactController.clear();
                  setState(() {
                    _pickedimage = null;
                  });
                },
              ),
              TextButton(
                child: const Text('Cancel'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }

    return AlertDialog(
      content: SingleChildScrollView(
        child: Column(children: <Widget>[
          Center(
            child: Stack(alignment: Alignment.center, children: [
              Container(
                  child: Container(
                      decoration: BoxDecoration(
                          shape: BoxShape.circle, color: Colors.yellowAccent),
                      margin:
                          EdgeInsets.symmetric(vertical: 30, horizontal: 30),
                      child: CircleAvatar(
                        radius: 71,
                        child: CircleAvatar(
                          radius: 65,
                          backgroundImage: _pickedimage == null
                              ? null
                              : FileImage(_pickedimage),
                        ),
                      ))),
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
          ),
          Form(
            key: _formKeys,
            child: TextFormField(
              keyboardType: TextInputType.number,
              controller: _contactController,
              decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white30),
                  ),
                  isDense: false,
                  contentPadding: EdgeInsets.all(8),
                  labelText: 'Input New Contact No.'),
              validator: (val) {
                if (val.isEmpty) {
                  return 'Please Enter New Contact No.';
                } else if (val.length != 11) {
                  return 'Must be a valid contact number';
                }
              },
              onChanged: (val) {
                setState(() {
                  contact = int.parse(val);
                });
              },
            ),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: <Widget>[
            TextButton(
                child: new Text("Update"),
                onPressed: () {
                  if (_formKeys.currentState.validate() && imgString == null) {
                    _showMyDialogNoImage().then((__) => setState(() {
                          getUserID();
                        }));
                  } else if (_formKeys.currentState.validate()) {
                    _showMyDialog().then((__) => setState(() {
                          getUserID();
                        }));
                  }
                }),
            TextButton(
                child: new Text("Close"),
                onPressed: () {
                  getUserID();
                  Navigator.of(context).pop();
                })
          ]),
        ]),
      ),
    );
  }
}
