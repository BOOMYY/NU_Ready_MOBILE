import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/home/widgets/announcement.dart';
import 'package:nu_ready/view/home/widgets/home_drawer.dart';
import 'package:nu_ready/view/SafetyOfficer/postAnnouncement.dart';

class officerHome extends StatefulWidget {
  @override
  _officerHomeState createState() => _officerHomeState();
}

class _officerHomeState extends State<officerHome> with TickerProviderStateMixin {
  TabController _tabcontroller;

  @override
  void initState(){
    super.initState();
    _tabcontroller = TabController(
        length: 2, vsync: this);
  }
  @override
  void dispose(){
    super.dispose();
    _tabcontroller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('NU-READY'),
        centerTitle: true,
        backgroundColor: kPrimaryColor,
      ),
      drawer: HomeDrawer(),
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            automaticallyImplyLeading: false,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
//             TODO DITO YUNG TITLE NA ICON AND TEXT
                Image.asset("assets/icons/ic-title-safety-guides.png", height: 30,
                ),
                const SizedBox(width: 10),
                Text("ANNOUNCEMENT")
              ],
            ),
            centerTitle: true,
            floating: false,
            primary: true,
            pinned: true,
            backgroundColor: appBar,
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Scaffold(
              appBar: TabBar(
                unselectedLabelColor: Colors.grey,
                labelColor: Colors.black,
                indicatorColor: Colors.black,
                indicatorWeight: 4.0,
                indicatorSize: TabBarIndicatorSize.tab,
                controller: _tabcontroller,
                tabs: <Widget>[
                  Tab(
                    text: 'Announcement',
                  ),
                  Tab(
                    text: 'Post Announcement',
                  ),
                ],
              ),
              body: TabBarView(
                controller: _tabcontroller,
                children: <Widget>[
                  announcementPage(),
                  postAnnouncementPage(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
