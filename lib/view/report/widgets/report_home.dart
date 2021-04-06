import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';

class Report_Home extends StatefulWidget {
  @override
  _Report_HomeState createState() => _Report_HomeState();
}

class _Report_HomeState extends State<Report_Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(

        ),
        appBar: AppBar(
          backgroundColor: kPrimaryColor,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/icons/ic-title-report.png",
                height: 30,
              ),
              const SizedBox(width: 10),
              Text("REPORT"),
            ],
          ),
        )
    );
  }
}
