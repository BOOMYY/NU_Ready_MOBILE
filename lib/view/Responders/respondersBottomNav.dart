import 'package:badges/badges.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/view/Responders/respondersDrawer.dart';
import 'package:nu_ready/view/Responders/respondersHome.dart';
import 'package:nu_ready/view/Responders/respondersReport.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Responders/respondersSOS.dart';
import 'package:nu_ready/view/Responders/respondersViewProf.dart';
import 'package:nu_ready/view/Safety_GuideLines/safety.dart';

class respondersHomePage extends StatefulWidget {
  @override
  _respondersHomePageState createState() => _respondersHomePageState();
  static final Route = '/officerHome';
}

class _respondersHomePageState extends State<respondersHomePage> {
  PageController _pageController = PageController();
  int _selectedIndex = 0;

  List<Widget> _screens =[
    respondersHome(),
    respondersReport(),
    respondersSOS(),
    respondersViewProfile(),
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
            btnNav(icon: new ImageIcon(AssetImage("assets/icons/ic-report.png"),
              color: _selectedIndex == 1
                  ? kFont
                  : Colors.white,
              size: 20,
            ),
              title: new Text("Report",
                  style: TextStyle(
                    fontFamily: 'Comfortaa',
                    fontSize: 12 ,
                    color: _selectedIndex == 1
                        ? kFont
                        : Colors.white,)
              ),
            ),
//          SOS
            btnNav(icon: new ImageIcon(AssetImage("assets/icons/sos.png"),
              color: _selectedIndex == 2
                  ? Colors.red
                  : Colors.white,
              size: 50,
            ),
              title: new Text("",
                  style: TextStyle(
                    fontFamily: 'Comfortaa',
                    fontSize: 0,
                    color: _selectedIndex == 2
                        ? kFont
                        : Colors.white,)
              ),
            ),
//          REQUEST HELP
            btnNav(icon: new ImageIcon(AssetImage("assets/icons/ic-request-help.png"),
              color: _selectedIndex == 3
                  ? kFont
                  : Colors.white,
            ),
              title: new Text("View Profile",
                  style: TextStyle(
                    fontFamily: 'Comfortaa',
                    fontSize: 12 ,
                    color: _selectedIndex == 3
                        ? kFont
                        : Colors.white,)
              ),
            ),
//          SAFETY GUIDES
            btnNav(icon: new ImageIcon(AssetImage("assets/icons/ic-first-aid.png"),
              color: _selectedIndex == 4
                  ? kFont
                  : Colors.white,
            ),
              title: new Text("Safety Guides",
                  style: TextStyle(
                    fontFamily: 'Comfortaa',
                    fontSize: 10,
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
          backgroundColor: kPrimaryColor,
          title:
          Text("NU-Ready",
            style: TextStyle(
              fontFamily: 'Comfortaa',
              color: kFont,
              fontSize: 16,
            ),),
          actions: [
            Padding(padding: EdgeInsets.all(10  ),
            child:Badge(
            badgeContent: Text('3'),
            child: Icon(Icons.notification_add),
                )
          )],
        ),
        drawer:
        respondersDrawer(),
      ),

    );
  }
}