import 'package:flutter/material.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyBottomNav.dart';
import 'package:nu_ready/view/SafetyOfficer/officerBottomNav.dart';
import 'package:nu_ready/view/SafetyOfficer/postAnnouncement.dart';
import 'package:nu_ready/view/view.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/login_screen/login.dart';
import 'package:nu_ready/view/Faculty/faculty.dart';
import 'package:nu_ready/view/SafetyOfficer/officerHome.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/signup_screen/signup.dart';
import 'package:shared_preferences/shared_preferences.dart';


Future <void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var id =prefs.getString("id");
    var ids = prefs.getString("ids");
    var officerID = prefs.getString("officerID");
    if(ids != null) {
      runApp(MaterialApp(
          home: ids == null ? loginPage() : facultyHomePage()));
//    initialRoute: id == null ? 'loginPage.Route' : 'HomePage.Route',
//    routes: {
//      HomePage.Route: (c) => HomePage(),
//      loginPage.Route: (c) => loginPage(),
//    },
      }else if (id != null){
      runApp(MaterialApp(
          home: id == null ? loginPage() : HomePage()));
     }else if (officerID != null){
      runApp(MaterialApp(
          home: officerID == null ? loginPage() : officerHomePage()));
     }else{
      runApp(MaterialApp(

          home: facultyHomePage()));
    }
}



//void main() {
//  WidgetsFlutterBinding.ensureInitialized();
//  runApp(MyApp());
//}
//
//class MyApp extends StatefulWidget {
//  // This widget is the root of your application.
//  @override
//  _MyAppState createState() => _MyAppState();
//}
//
//class _MyAppState extends State<MyApp> {
//  Future<Null> getUserID()async {
//    SharedPreferences prefs = await SharedPreferences.getInstance();
//    print("SHAREDPREFERENCES: ${prefs.getString("id")}");
//    id =prefs.getString("id");
//  }
//
//String id;
//
//  @override
//  void initState() {
//
//    super.initState();
//    getUserID();
//  }
//
//  Widget build(BuildContext context) {
//    return LayoutBuilder(
//      builder: (context, constraints) {
//        return OrientationBuilder(
//          builder: (context, orientation) {
//            SizeConfig().init(constraints, orientation);
//            print("VALUEEEEEEEEEEEEEEE: "+ id.toString());
//            print("TESTING: " +(getUserID().toString() == 'null').toString());
//            if(id.toString() == "null") {
//              return MaterialApp(
//                debugShowCheckedModeBanner: false,
//                home: loginPage(),
//              );
//            }else{
//              return MaterialApp(
//                debugShowCheckedModeBanner: false,
//                home: HomePage(),
//              );
//            }},
//        );
//      },
//    );
//}
//}
