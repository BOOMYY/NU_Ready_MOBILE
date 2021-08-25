import 'package:flutter/material.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyBottomNav.dart';
import 'package:nu_ready/view/Responders/respondersBottomNav.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterMode.dart';
import 'package:nu_ready/view/SafetyOfficer/officerBottomNav.dart';
import 'package:nu_ready/view/Splash%20Screen/splashScreen.dart';
import 'package:nu_ready/view/view.dart';
import 'package:nu_ready/view/login_screen/login.dart';
import 'package:shared_preferences/shared_preferences.dart';


Future <void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  var id = prefs.getString("id");
  var ids = prefs.getString("ids");
  var officerID = prefs.getString("officerID");
  var respondersID = prefs.getString("respondersID");
  if (ids != null) {
//    if(disaster.disaster==true){
//      home: ids ==null ? splashScreen() : disasterOnModule()));
//    }else{
    runApp(MaterialApp(
        home: ids == null ? SplashScreen() : facultyHomePage()));
  } else if (id != null) {
    runApp(MaterialApp(
        home: id == null ? SplashScreen() : HomePage()));
  } else if (officerID != null) {
    runApp(MaterialApp(
        home: officerID == null ? SplashScreen() : officerHomePage()));
  }else if(respondersID != null){
    runApp(MaterialApp(
        home: respondersID == null ? SplashScreen() : respondersHomePage()));
  }else{
      runApp(MaterialApp(

          home:SplashScreen()));
  }
}

