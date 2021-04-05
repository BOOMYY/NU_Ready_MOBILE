import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';

class Home_Announcement extends StatefulWidget {
  @override
  _Home_AnnouncementState createState() => _Home_AnnouncementState();
}

class _Home_AnnouncementState extends State<Home_Announcement> {
  @override
  Widget build(BuildContext context) {
    return Container(
      //TODO TITLE HEADER ONLY
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget> [
          Container(
            color: kPrimaryColor,
            height: 55,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(Icons.emoji_emotions,
                  color: Colors.white,
                ),
                const SizedBox(width: 5),
                Text("ANNOUNCEMENT",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),),
              ],
            ),
          )
        ],
      ),
    );
  }
}
