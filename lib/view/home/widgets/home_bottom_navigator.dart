import 'package:flutter/material.dart';
import 'package:nu_ready/view/home/widgets/home_announcement.dart';
import 'package:nu_ready/view/home/widgets/home_drawer_header.dart';
import 'package:nu_ready/view/report/widgets/report_home.dart';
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
    Report_Home(),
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
          size: 7 * SizeConfig.imageSizeMultiplier,
        ),
        title: new Text("Home",
            style: TextStyle(
              fontSize: 2.5 * SizeConfig.textMultiplier,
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
            size: 7 * SizeConfig.imageSizeMultiplier,
          ),
           title: new Text("Report",
              style: TextStyle(
                fontSize: 2.5 * SizeConfig.textMultiplier,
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
            size: 10 * SizeConfig.imageSizeMultiplier,
          ),
            title: new Text("",
              style: TextStyle(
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
            size: 7 * SizeConfig.imageSizeMultiplier,
          ),
            title: new Text("Request Help",
              style: TextStyle(
                fontSize: 1.8 * SizeConfig.textMultiplier,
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
            size: 7 * SizeConfig.imageSizeMultiplier,
          ),
            title: new Text("Safety Guides",
              style: TextStyle(
                fontSize: 1.8 * SizeConfig.textMultiplier,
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