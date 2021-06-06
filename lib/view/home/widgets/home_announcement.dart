import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/home/widgets/announcement.dart';

class Home_Announcement extends StatefulWidget {
  @override
  _Home_AnnouncementState createState() => _Home_AnnouncementState();
}

class _Home_AnnouncementState extends State<Home_Announcement> {
  static final Route = '/home';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: announcementPage(),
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
