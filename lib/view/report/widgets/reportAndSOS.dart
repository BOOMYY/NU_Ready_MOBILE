import 'package:flutter/material.dart';
import 'package:nu_ready/view/report/widgets/report_home.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:nu_ready/view/sos/widgets/sos_home.dart';
import 'package:nu_ready/style_widgets/style.dart';

class Request_Help extends StatefulWidget {
  @override
  _Request_HelpState createState() => _Request_HelpState();
}

class _Request_HelpState extends State<Request_Help> with SingleTickerProviderStateMixin{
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
    return  Scaffold(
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
                Text("REQUEST HELP AND REPORT",style: TextStyle(fontFamily: 'Comfortaa',fontSize: 15),)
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
                    text: 'REQUEST HELP',
                  ),
                  Tab(
                    text: 'REPORT',
                  ),
                ],
              ),
              body: TabBarView(
                controller: _tabcontroller,
                children: <Widget>[
                  Sos_Home(),
                  Report_Home(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}