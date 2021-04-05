import 'package:flutter/material.dart';
import 'package:nu_ready/view/home/widgets/home_announcement.dart';
import 'package:nu_ready/view/home/widgets/home_drawer_header.dart';
import 'package:nu_ready/view/sos/widgets/sos_home.dart';
import 'home_drawer.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Safety_GuideLines/safety.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  PageController _pageController = PageController();
  int _selectedIndex = 0;

  List<Widget> _screens =[
    Home_Announcement(),
    Practice_2(),
    Sos_Home(),
    Practice_4(),
    Safety_Home()
  ];

  void _onPageChanged(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onItemTapped(int selectedIndex) {
    _pageController.jumpToPage(selectedIndex);
  }

  btnNav({Icon icon, Text title}){
    return BottomNavigationBarItem(
        icon: icon,
       title: title,
    );

}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: PageView(
          controller: _pageController,
          children: _screens,
          onPageChanged: _onPageChanged,
          physics: NeverScrollableScrollPhysics(),
        ),

//        TODO: BOTTOM NAV NAMAN DITO.
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: kPrimaryColor,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
        iconSize: 25,
        items: [
//          HOME
          btnNav(icon: Icon(Icons.home,
        color: _selectedIndex == 0
            ? kFont
            : Colors.white,
          ), title: new Text("Home",
          style: TextStyle(
          fontSize: 13,
        color: _selectedIndex == 0
            ? kFont
            : Colors.white,)
          ),
          ),
//          REPORT
          btnNav(icon: new Icon(Icons.report,
            color: _selectedIndex == 1
                ? kFont
                : Colors.white,),
           title: new Text("Report",
              style: TextStyle(
                fontSize: 13,
                color: _selectedIndex == 1
                    ? kFont
                    : Colors.white,)
          ),
          ),
//          SOS
          btnNav(icon: Icon(Icons.announcement_rounded,
            color: _selectedIndex == 2
            ? kFont
                : Colors.white,),  title: new Text("SOS",
              style: TextStyle(
                fontSize: 13,
                color: _selectedIndex == 2
                    ? kFont
                    : Colors.white,)
          ),
          ),
//          REQUEST HELP
          btnNav(icon: Icon(Icons.help,
            color: _selectedIndex == 3
                ? kFont
                : Colors.white,), title: new Text("Request Help",
              style: TextStyle(
                fontSize: 12,
                color: _selectedIndex == 3
                    ? kFont
                    : Colors.white,)
          ),
          ),
//          SAFETY GUIDES
          btnNav(icon: Icon(Icons.fire_extinguisher,
            color: _selectedIndex == 4
                ? kFont
                : Colors.white,), title: new Text("Safety guides",
              style: TextStyle(
                fontSize: 11,
                color: _selectedIndex == 4
                    ? kFont
                    : Colors.white,)
          ),
          ),
        ],
      ),
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.blueAccent,
          title:
          Text("NU-Ready",
            style: TextStyle(
              color: kFont,
            ),),
        ),
        drawer: HomeDrawer(),
      ),

    );
  }
}