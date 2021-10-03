import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/home/widgets/announcement.dart' ;
import 'package:http/http.dart' as http;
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

  void fetchData() async {
    final response = await http.get(Uri.parse('http://192.168.254.198:3000/disasterMode/6114c9d243f87609a25495b2'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    print(disaster.disaster);
    if (response.statusCode == 200) {
      setState(() {
        disasterMode = disaster.disaster;
      });
    }
  }

  @override
  void initState() {
    fetchData();
    print(disasterMode);
    super.initState();
    connect();
    if(disasterMode == 'true') {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await showDialog<String>(
          context: context,
          builder: (BuildContext context) =>
          new safeUnsafe(
          ),
        );
      });
    }else{
      print('im here nigga');
    }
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
            Text("ANNOUNCEMENTS"),
          ],
        ),
      )
    );
  }
}

