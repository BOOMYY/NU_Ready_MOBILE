import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/home/widgets/announcement.dart' ;
import 'package:http/http.dart' as http;
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Home_Announcement extends StatefulWidget {
  @override
  _Home_AnnouncementState createState() => _Home_AnnouncementState();
}

class _Home_AnnouncementState extends State<Home_Announcement> {
  static final Route = '/home';
  bool disasterMode;
  IO.Socket socket;

  void connect(){
    socket = IO.io("http://192.168.254.198:3000",<String,dynamic>{
      "transports": ["websocket"],
      "autoConnect": false,
    });
    socket.connect();
    socket.onConnect((data) => print("Connected"));
    print(socket.connected);
  }



  @override
  void initState() {
    print(disasterMode);
    super.initState();
    connect();
  }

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
            Text("ANNOUNCEMENTS",style: textStyleTitle,),
          ],
        ),
      )
    );
  }
}

