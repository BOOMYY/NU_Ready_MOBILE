import 'dart:convert';
import 'dart:io' as Io;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Profile/classManagement.dart';
import 'package:nu_ready/view/Profile/viewProfile.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../constanst.dart';

class ProfileCM extends StatefulWidget {
  @override
  _ProfileCMState createState() => _ProfileCMState();
}

class _ProfileCMState extends State<ProfileCM>with SingleTickerProviderStateMixin{
  TabController _tabcontroller;

  String id;
  String name = "Steeeeeve";
  String studentNo = "xxx";
  String section = "inf";
  String adviser = "ss";
  String college;
  int contact;
  String img= null;
  Student student = Student('', '', 0, '','', '', '', '', '','');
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
  Uint8List bytesImage;
  Image decodedImage = null;

  Image base64ToImage(String img){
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
  Future<Null> fetchImageAndContact()async{
    final response = await http.get(Uri.parse('${usersList}${id}'));
    StudentFetch student = StudentFetch.fromJson(json.decode(response.body));
    print(response.statusCode);
    print(student.img);
  }

  @override
  void initState(){
    super.initState();
    fetchImageAndContact();
    _tabcontroller = TabController(
        length: 2, vsync: this);

  }
  @override
  void dispose(){
    super.dispose();
    _tabcontroller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: RefreshIndicator(
        onRefresh: fetchImageAndContact,
        child: CustomScrollView(
          slivers: <Widget>[
              SliverAppBar(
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
                        }).then((_) => setState((){
                      getUserID();
                    }));
                  },
                )
              ],
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Scaffold(
                appBar: TabBar(
                  unselectedLabelColor: Colors.grey,
                  labelColor: Colors.black,
                  indicatorColor: Colors.black,
                  indicatorWeight: 4.0,
                  indicatorSize: TabBarIndicatorSize.tab,
                  controller: _tabcontroller,
                  tabs: <Widget>[
                    Tab(
                      text: 'Profile',
                    ),
                    Tab(
                      text: 'Class Management',
                    ),
                  ],
                ),
                body: TabBarView(
                  controller: _tabcontroller,
                  children: <Widget>[
                    ViewProfile(),
                    ClassManagement(),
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
