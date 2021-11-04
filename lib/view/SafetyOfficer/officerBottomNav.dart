import 'package:flutter/material.dart';
import 'package:nu_ready/view/SafetyOfficer/officerDrawer.dart';
import 'package:nu_ready/view/SafetyOfficer/officerHome.dart';
import 'package:nu_ready/view/SafetyOfficer/officerReport.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/SafetyOfficer/officerSOS.dart';
import 'package:nu_ready/view/SafetyOfficer/officerViewProf.dart';
import 'package:nu_ready/view/Safety_GuideLines/safety.dart';

import 'disasterMode.dart';

class officerHomePage extends StatefulWidget {
  @override
  _officerHomePageState createState() => _officerHomePageState();
  static final Route = '/officerHome';
}

class _officerHomePageState extends State<officerHomePage> {
  PageController _pageController = PageController();
  int _selectedIndex = 0;

  List<Widget> _screens =[
    officerHome(),
//    officerReport(),
    disasterMode(),
    officerViewProfile(),
    //Safety_Home()
  ];

  void _onPageChanged(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onItemTapped(int selectedIndex) {
    _pageController.jumpToPage(selectedIndex);
  }

  btnNav({ImageIcon icon, Text title}){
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
          items: [
//          HOME
            BottomNavigationBarItem(
              icon: Icon(Icons.home,
                color: _selectedIndex == 0
                    ? kFont
                    : Colors.white,
                size: 20,
              ),
              title: new Text("Home",
                  style: TextStyle(
                    fontFamily: 'Comfortaa',
                    fontSize: 12 ,
                    color: _selectedIndex == 0
                        ? kFont
                        : Colors.white,)
              ),
            ),

//          REPORT
//            btnNav(icon: new ImageIcon(AssetImage("assets/icons/ic-report.png"),
//              color: _selectedIndex == 1
//                  ? kFont
//                  : Colors.white,
//              size: 20,
//            ),
//              title: new Text("Report",
//                  style: TextStyle(
//                    fontSize: 12 ,
//                    color: _selectedIndex == 1
//                        ? kFont
//                        : Colors.white,)
//              ),
//            ),
////          SOS
            btnNav(icon: new ImageIcon(AssetImage("assets/icons/icons_disaster_mode.png"),
              color: _selectedIndex == 1
                  ? Colors.red
                  : Colors.red,
            ),
              title: new Text("Disaster Mode",
                  style: TextStyle(
                    fontFamily: 'Comfortaa',
                    fontSize: 12,
                    color: _selectedIndex == 1
                        ? kFont
                        : Colors.white,)
              ),
            ),
//          REQUEST HELP
            btnNav(icon: new ImageIcon(AssetImage("assets/icons/ic-request-help.png"),
              color: _selectedIndex == 2
                  ? kFont
                  : Colors.white,
            ),
              title: new Text("View Profile",
                  style: TextStyle(
                    fontFamily: 'Comfortaa',
                    fontSize: 12 ,
                    color: _selectedIndex == 2
                        ? kFont
                        : Colors.white,)
              ),
            ),
//          SAFETY GUIDES
//            btnNav(icon: new ImageIcon(AssetImage("assets/icons/ic-first-aid.png"),
//              color: _selectedIndex == 4
//                  ? kFont
//                  : Colors.white,
//            ),
//              title: new Text("Safety Guides",
//                  style: TextStyle(
//                    fontSize: 11,
//                    color: _selectedIndex == 4
//                        ? kFont
//                        : Colors.white,)
//              ),
          //  ),
          ],
        ),
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          backgroundColor: kPrimaryColor,
          title:
          Text("NU-Ready",
            style: TextStyle(
              fontFamily: 'Comfortaa',
              color: kFont,
              fontSize: 16,
            ),),
        ),
        drawer:
        OfficerDrawer(),
      ),

    );
  }
}