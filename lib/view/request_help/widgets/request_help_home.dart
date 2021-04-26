import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/components/button/progress_state_button.dart';

class Request_Help_Home extends StatefulWidget {
  @override
  _Request_Help_HomeState createState() => _Request_Help_HomeState();
}

class _Request_Help_HomeState extends State<Request_Help_Home> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: <Widget> [
            Center(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: new Text("What is the incident?",
                  style: TextStyle(
                    fontSize: 2.5 * SizeConfig.textMultiplier,
                    fontWeight: FontWeight.w500,
                  ),),
              ),
            ),
          ],
        ),
      ),
        appBar: AppBar(
          backgroundColor: kPrimaryColor,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/icons/ic-title-request-help.png",
                height: 30,
              ),
              const SizedBox(width: 10),
              Text("REQUEST FOR HELP"),
            ],
          ),
        )
    );
  }
}
