import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';

class Home_Announcement extends StatefulWidget {
  @override
  _Home_AnnouncementState createState() => _Home_AnnouncementState();
}

class _Home_AnnouncementState extends State<Home_Announcement> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Card(
                margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
                child: ListTile(
                  title: Text(
                      'SAMPLE LANG MUNA MGA BOSS'
                  ),
                  subtitle: Text("APRIL 4. 2021"),
                  trailing: Icon(Icons.house),
                ),
              )
            ],
          ),
        ),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/icons/ic-title-announcement.png",
              height: 30,
            ),
            const SizedBox(width: 10),
            Text("ANNOUNCEMENTS"),
          ],
        ),
      )
    );
  }
}
