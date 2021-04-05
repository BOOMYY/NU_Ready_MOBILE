import 'package:flutter/material.dart';
import 'first_aid_list.dart';
import 'evacuation_plan.dart';
import 'package:nu_ready/style_widgets/style.dart';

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
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
//             TODO DITO YUNG TITLE NA ICON AND TEXT
                  Image.asset("assets/icons/first aid.png",
                  ),
                    const SizedBox(width: 5),
                    Text("SAFETY GUIDES")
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
                      text: 'First Aid',
                    ),
                    Tab(
                      text: 'Evacuation Plan',
                    ),
                  ],
                ),
                body: TabBarView(
                  controller: _tabcontroller,
                  children: <Widget>[
                    first_Aid_List(),
                    evacutaion_plan(),
                  ],
                Image.asset("assets/icons/first aid.png",
                ),
                const SizedBox(width: 5),
                Text("SAFETY GUIDES")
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
                    text: 'First Aid',
                  ),
                  Tab(
                    text: 'Evacuation Plan',
                  ),
                ],
              ),
              body: TabBarView(
                controller: _tabcontroller,
                children: <Widget>[
                  first_Aid_List(),
                  evacutaion_plan(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
