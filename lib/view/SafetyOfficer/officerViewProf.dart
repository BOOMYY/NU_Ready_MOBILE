import 'dart:convert';
import 'dart:io' as Io;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyCons.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../constanst.dart';
import 'disasterCons.dart';
import 'officerCons.dart';
class officerViewProfile extends StatefulWidget {
  @override
  _officerViewProfileState createState() => _officerViewProfileState();
}

class _officerViewProfileState extends State<officerViewProfile> {

  String id;
  String name = "Steeeeeve";
  String empNo = "xxx";
  int contact;
  String college;
  var _pickedimage;
  String img= null;
  String base64Image = "";
  String imgString = null;
  void imageToBase64() async {
    List<int> imageBytes = await _pickedimage.readAsBytes();
    base64Image =  base64Encode(imageBytes);
    imgString = base64Image;
    print(base64Image.substring(0,100));
    print("SUBSTRINGGGGGGGGGGGGGGGGGGGGGGG"+imgString.substring(0,100));
  }
  Uint8List bytesImage;
  Image decodedImage = null;

  Image base64ToImage(String img){
    print(img);
    String imgString = img;
    bytesImage = Base64Decoder().convert(imgString);
    return Image.memory(bytesImage);
  }


  Future<Null> getUserID()async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id =prefs.getString("officerID");
      name = prefs.getString("fullname");
      empNo = prefs.getString("empID");
      contact = prefs.getInt("contact");
      img = prefs.getString("imahe");
      college = prefs.getString("college");
    });
    print(img);
    print(contact);
  }


  @override
  void initState() {
    super.initState();
    getUserID();
    fetchDisasterData();

  }

  String date() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat('MMM-dd-yyyy').format(now);
    print(formatDate);
    return formatDate.toString();
  }

  void fetchDisasterData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    getUserID();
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

  Future<Null> fetchImageAndContact()async{
    final response = await http.get(Uri.parse('${officerList}${id}'));
    StudentFetch student = StudentFetch.fromJson(json.decode(response.body));
    print(response.statusCode);
    print(student.img);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
//             TODO DITO YUNG TITLE NA ICON AND TEXT
//            Image.asset("assets/icons/ic-title-safety-guides.png", height: 30,
//            ),
            Icon(Icons.account_circle),
            const SizedBox(width: 10),
            Text("PROFILE",style: textStyleTitle,)
          ],
        ),
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        actions: <Widget>[
          IconButton(
            icon: Icon(
              Icons.border_color_outlined,
              color: Colors.white,
            ),
            onPressed: () {
              showDialog(
                  barrierDismissible: false,
                  context: context,
                  builder: (BuildContext context) {
                    return updateDialog();
                  }).then((__) => setState((){
                getUserID();
              }));
            },
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: fetchImageAndContact,
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(10),
            child: Center(
              child: Column(
                children: <Widget>[
                  Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blueAccent,width: 4),
                  ),
                  child: img == null||img==""?Image(image: AssetImage('assets/images/no.png'),width: 150,height: 150,): base64ToImage(img)),
                  SizedBox(
                    height: 15,
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Container(
                            width: 70,
                            child: Text('Name')),
                        Container(
                          width: MediaQuery.of(context).size.width*0.7,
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
                  SizedBox(height: 15,),
                  Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Container(
                            width: 70,
                            child: Text('Emp ID.')),
                        Container(
                          width: MediaQuery.of(context).size.width*0.7,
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
                  SizedBox(height: 15,),
                  Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Container(
                            width: 70,
                            child: Text('College')),
                        Container(
                          width: MediaQuery.of(context).size.width*0.7,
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
                  SizedBox(height: 15,),
                  Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Container(
                            width: 70,
                            child: Text('Contact')),
                        Container(
                          width: MediaQuery.of(context).size.width*0.7,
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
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
  String empNo;
  String img= null;
  int contact;
  String college;


  var _pickedimage;
  final picker = ImagePicker();

  String base64Image = "";
  String imgString = null;
  void imageToBase64() async {
    List<int> imageBytes = await _pickedimage.readAsBytes();
    base64Image =  base64Encode(imageBytes);
    imgString = base64Image;
    print(base64Image.substring(0,100));
    print("SUBSTRINGGGGGGGGGGGGGGGGGGGGGGG"+imgString.substring(0,100));
  }

  Future getImages() async {
    var pickedFile = await picker.getImage(source: ImageSource.gallery, imageQuality: 80,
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

  Future<Null> getUserID() async {
    prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("officerID");
      name = prefs.getString("fullname");
      empNo = prefs.getString("empID");
      college = prefs.getString("college");
      contact = prefs.getInt("contact");
      img = prefs.getString("imahe");
    });
    print(college);
    print(contact);
    print(img);
    print(contact);
    print("Imaheeeeeee${img}");
  }
  Uint8List bytesImage;

  Image decodedImage = null;

  Image base64ToImage(String img){
    print(img);
    String imgString = img;
    bytesImage = Base64Decoder().convert(imgString);
    return Image.memory(bytesImage);
  }

  Future<Officer> update(img,contact) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    Map data = {
      "contact": contact,
      "img": img,
    };
    String body = json.encode(data);
    http.Response response = await http.patch(
      Uri.parse('${officerList}${id}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    print(img);
    if (response.statusCode == 200) {
      Fluttertoast.showToast(
          msg: "Updated Successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
      _prefs.setString("imahe",img);
      _prefs.setInt("contact",contact);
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
    print("IMGGGG"+img.toString());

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
                    Text('You did not select any image are you sure you want to update?'),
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
                      SizedBox(height: 10.0,),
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
                  update(imgString,contact);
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
        child: Column(
            children: <Widget>[
              Center(
                child: Stack(alignment: Alignment.center, children: [
                  Container(
                      child: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.yellowAccent
                          ),
                          margin: EdgeInsets.symmetric(vertical: 30,horizontal: 30),
                          child:CircleAvatar(
                            radius: 71,
                            child: CircleAvatar(
                              radius: 65,
                              backgroundImage: _pickedimage == null?null:FileImage(_pickedimage),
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
                  validator: (val){
                    if(val.isEmpty){
                      return 'Please Enter New Contact No.';
                    }else if(val.length!=11){
                      return 'Must Be A Valid Contact Number';
                    }
                  },
                  onChanged: (val) {
                    setState(() {
                      contact = int.parse(val);
                    });
                  },
                ),
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children:<Widget>[
                    TextButton(
                        child: new Text("Update"),
                        onPressed: () {
                          if (_formKeys.currentState.validate() && imgString == null) {
                            _showMyDialogNoImage().then((__) => setState(() {
                              getUserID();
                            }));
                          }else if(_formKeys.currentState.validate()){
                            _showMyDialog().then((__) => setState(() {
                              getUserID();
                            }));
                          }
                        }),

                    TextButton(
                        child: new Text("Close"),
                        onPressed: () {
                          Navigator.of(context).pop();
                        }
                    )
                  ]
              ),
            ]),
      ),);
  }
}
