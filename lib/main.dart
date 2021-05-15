import 'package:flutter/material.dart';
import 'package:nu_ready/view/view.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/login_screen/login.dart';
import 'package:nu_ready/view/Faculty/faculty.dart';
import 'package:nu_ready/view/SafetyOfficer/officerHome.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/signup_screen/signup.dart';
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return OrientationBuilder(
          builder: (context, orientation) {
            SizeConfig().init(constraints, orientation);
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              home: loginPage(),
            );
          },
        );
      },
    );
}
}
