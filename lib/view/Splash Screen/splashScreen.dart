import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'dart:async';
import 'package:nu_ready/view/login_screen/login.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 4), () {
      Navigator.of(context)
          .pushReplacement(MaterialPageRoute(builder: (_) => loginPage()));
    });
  }
  static const colorizeColors = [
    Colors.cyan,
    Colors.blue,
    Colors.indigo,
    Color(0xFF293394),
    Colors.deepPurpleAccent,
    Colors.yellow,
    Colors.yellowAccent,
    Colors.amber,
    Colors.amberAccent,
  ];
  static const colorizeTextStyle = TextStyle(
    fontSize: 60.0,
    fontFamily: 'Permanent Marker',
  );

  static const rotateTextStyle = TextStyle(
    color: Color(0xB3B3B300),
    fontSize: 60.0,
    fontFamily: 'Permanent Marker',
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        decoration: BoxDecoration(
        color: Colors.white
//          gradient: LinearGradient(
//              begin:Alignment.topLeft,
//              end: Alignment.bottomRight,
//              stops: [0.1,0.4,0.5,0.8,2],
//              colors: [Color(0xFF293394),Colors.white,Colors.white,Colors.white,Color(0xB3B3B300)]),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // logo here
              SizedBox(height: 0,),
              Image.asset(
                'assets/icons/ic.gif',
                width: 150,
              ),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    AnimatedTextKit(
                      animatedTexts: [
                        ColorizeAnimatedText('NU', textStyle: colorizeTextStyle, colors: colorizeColors,speed: const Duration(seconds: 7)),
                      ],
                      totalRepeatCount: 4,
                      pause: const Duration(milliseconds: 4000),
                    ),
                    const SizedBox(width: 20.0, height: 100.0),
                    AnimatedTextKit(
                      animatedTexts: [
                        RotateAnimatedText('READY', textStyle: rotateTextStyle,duration: Duration(seconds: 5)),
                      ],
                      totalRepeatCount: 1,
                    ),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
