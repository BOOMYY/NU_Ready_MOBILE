import 'package:flutter/material.dart';
import 'package:nu_ready/view/home/widgets/home_drawer_header.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  PageController _pageController = PageController();
  int _selectedIndex = 0;

  List<Widget> _screens =[
    Practice(),
    Practice_2(),
    Practice_3(),
    Practice_4(),
    Practice_5()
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
        backgroundColor: Color(0xFF293394),
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
        iconSize: 25,
        items: [
//          HOME
          btnNav(icon: Icon(Icons.home,
            color: _selectedIndex == 0
                ? Color(0xFFFFFB800)
                : Colors.white,
          ), title: new Text("Home",
              style: TextStyle(
                fontSize: 13,
                color: _selectedIndex == 0
                    ? Color(0xFFFFFB800)
                    : Colors.white,)
          ),
          ),
//          REPORT
          btnNav(icon: new Icon(Icons.report,
            color: _selectedIndex == 1
                ? Color(0xFFFFFB800)
                : Colors.white,),
            title: new Text("Report",
                style: TextStyle(
                  fontSize: 13,
                  color: _selectedIndex == 1
                      ? Color(0xFFFFFB800)
                      : Colors.white,)
            ),
          ),
//          SOS
          btnNav(icon: Icon(Icons.announcement_rounded, size: 35.0,
            color: _selectedIndex == 2
                ? Color(0xFFFFFB800)
                : Colors.white,),  title: new Text("SOS",
              style: TextStyle(
                fontSize: 13,
                color: _selectedIndex == 2
                    ? Color(0xFFFFFB800)
                    : Colors.white,)
          ),
          ),
//          REQUEST HELP
          btnNav(icon: Icon(Icons.help,
            color: _selectedIndex == 3
                ? Color(0xFFFFFB800)
                : Colors.white,), title: new Text("Request Help",
              style: TextStyle(
                fontSize: 12,
                color: _selectedIndex == 3
                    ? Color(0xFFFFFB800)
                    : Colors.white,)
          ),
          ),
//          SAFETY GUIDES
          btnNav(icon: Icon(Icons.medical_services,
            color: _selectedIndex == 4
                ? Color(0xFFFFFB800)
                : Colors.white,), title: new Text("Safety guides",
              style: TextStyle(
                fontSize: 11,
                color: _selectedIndex == 4
                    ? Color(0xFFFFFB800)
                    : Colors.white,)
          ),
          ),
        ],
      ),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Color(0xFF293394),
          iconTheme: IconThemeData(color: Colors.black),
          title: Center(
              child: Text("NU-Ready",
              style: TextStyle(
                color: Color(0xFFFFFB800),
              ),)),
        ),

      ),

    );
  }
}