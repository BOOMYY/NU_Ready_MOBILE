import 'package:flutter/material.dart';
import 'package:nu_ready/view/view.dart';
import 'package:nu_ready/view/signup_screen/signup.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignupPage(),
    );
}
}
