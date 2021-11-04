import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyDrawer.dart';
import 'package:nu_ready/view/Faculty/widgets/status_list.dart';
import 'package:nu_ready/view/Faculty/widgets/verify_students.dart';
import 'package:nu_ready/view/home/widgets/announcement.dart';
import 'package:nu_ready/view/home/widgets/home_drawer.dart';
import 'package:nu_ready/view/signup_screen/shared/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';


class homeFaculty extends StatefulWidget {
  @override
  _homeFacultyState createState() => _homeFacultyState();
}

class _homeFacultyState extends State<homeFaculty> with SingleTickerProviderStateMixin{
  TabController _tabcontroller;
  String id="";
  String name = "x";
  String empID="";

  Future<Null> getUserID()async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id =prefs.getString("ids");
      name = prefs.getString("fullname");
      empID = prefs.getString("employeeID");
    });
    print(id);
    print(name);
  }

  @override
  void initState(){
    getUserID();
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
                Text("STUDENT LIST",style: textStyleTitle,)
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
                    text: 'Safety Status List',
                  ),
                ],
              ),
              body: TabBarView(
                controller: _tabcontroller,
                children: <Widget>[
                  announcementPage(),
                  StatusList(),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
