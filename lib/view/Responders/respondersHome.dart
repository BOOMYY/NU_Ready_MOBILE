import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/home/widgets/announcement.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';

class respondersHome extends StatefulWidget {
  @override
  _respondersHomeState createState() => _respondersHomeState();
}

class _respondersHomeState extends State<respondersHome> with TickerProviderStateMixin {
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
          automaticallyImplyLeading: false,
          backgroundColor: kPrimaryColor,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/icons/ic-title-announcement.png",
                height: 30,
              ),
              const SizedBox(width: 10),
              Text("ANNOUNCEMENTS",style:textStyleTitle),
            ],
          ),
        ),
//      body: CustomScrollView(
//        slivers: <Widget>[
//          SliverAppBar(
//            automaticallyImplyLeading: false,
//            title: Row(
//              mainAxisAlignment: MainAxisAlignment.center,
//              children: <Widget>[
////             TODO DITO YUNG TITLE NA ICON AND TEXT
//                Image.asset("assets/icons/ic-title-safety-guides.png", height: 30,
//                ),
//                const SizedBox(width: 10),
//                Text("ANNOUNCEMENT")
//              ],
//            ),
//            centerTitle: true,
//            floating: false,
//            primary: true,
//            pinned: true,
//            backgroundColor: appBar,
//          ),
//          SliverFillRemaining(
//            hasScrollBody: false,
//            child: Scaffold(
//              appBar: TabBar(
//                unselectedLabelColor: Colors.grey,
//                labelColor: Colors.black,
//                indicatorColor: Colors.black,
//                indicatorWeight: 4.0,
//                indicatorSize: TabBarIndicatorSize.tab,
//                controller: _tabcontroller,
//                tabs: <Widget>[
//                  Tab(
//                    text: 'Announcement',
//                  ),
//                  Tab(
//                    text: 'Responders',
//                  ),
//                ],
//              ),
//              body: TabBarView(
//                controller: _tabcontroller,
//                children: <Widget>[
                  body: announcementPage(),
//                  respondersFeatures(),
//                ],
//              ),
//            ),
//          ),
//        ],
//      ),
    );
  }
}
