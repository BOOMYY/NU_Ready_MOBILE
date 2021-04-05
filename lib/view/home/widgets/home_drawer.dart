import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:nu_ready/view/home/widgets/home_drawer_header.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';



class HomeDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: <Widget>[
          new DrawerHeader(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey,
                width: 1.0,
                ),
              ),
              color: Colors.white,
            ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
//              TODO DITO YUNG IMAGE
              backgroundImage: NetworkImage("https://i.pinimg.com/originals/f9/ee/d8/f9eed84134054f2cbe12f5a1365f57c5.jpg"),
              backgroundColor: Colors.black,
              radius: 50,
            ),
           const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const SizedBox(height: 50),
//                    TODO DITO YUNG NAME
                    Text('Steve Rogers',
//                    style: ,
                    ),
                    const SizedBox(height: 4),
//                    TODO DITO NAMAN STUDENT NUMBER
                    Text('2018-123456',
////                    style: ,
                    ),
                  ],
              ),
            ),
          ],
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
          new ListTile(
            leading: new Icon(Icons.message_sharp),
            title: new Text("Inbox",
//            style: ,)
            ),
          ),
          SizedBox(height: 330),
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

          new ListTile(
            leading: const Icon(CupertinoIcons.square_arrow_left,
            color: Colors.red,),
              title: new Text('Log out',
                style: TextStyle(
                    color: Colors.red,
                  ),
              )
          )
        ],
      ),
    );
  }
}


