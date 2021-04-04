import 'package:flutter/material.dart';
import 'first_aid_list.dart';
import 'evacuation_plan.dart';
//import 'package:nu_ready/style_widgets/animation/colors.dart';

class Safety_Home extends StatefulWidget {
  @override
  _Safety_HomeState createState() => _Safety_HomeState();
}

class _Safety_HomeState extends State<Safety_Home> with SingleTickerProviderStateMixin{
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
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xff293394),
        title: Row(
          children: <Widget>[
            const SizedBox(width: 75),
//             TODO DITO YUNG TITLE NA ICON AND TEXT
            Icon(Icons.emoji_emotions),
            const SizedBox(width: 5),
            Text("SAFETY GUIDES")
          ],
        ),
        bottom:  TabBar(
          labelColor: Colors.black,
          indicatorColor: Colors.black,
          indicatorWeight: 4.0,
          indicatorSize: TabBarIndicatorSize.tab,
          controller: _tabcontroller,
          tabs: <Widget>[
            Tab(
              text: 'First Aid',
            ),
            Tab(
              text: 'Evacuation Plan',
            ),
          ],
        ),
      ),
      body: TabBarView(
            controller: _tabcontroller,
            children: <Widget>[
              first_Aid_List(),
              evacutaion_plan(),
            ],
          ),

    );
  }
}


