import 'package:badges/badges.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/view/Profile/profileAndCM.dart';
import 'package:nu_ready/view/Profile/viewProfile.dart';
import 'package:nu_ready/view/Responders/reportsFetching.dart';
import 'package:nu_ready/view/SafetyOfficer/sosFetching.dart';
import 'package:nu_ready/view/home/widgets/home_announcement.dart';
import 'package:nu_ready/view/home/widgets/studNotifReports.dart';
import 'package:nu_ready/view/report/widgets/reportAndSOS.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../constanst.dart';
import 'home_drawer.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Safety_GuideLines/safety.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
  static final Route = '/studentHome';
}

class _HomePageState extends State<HomePage> {
  PageController _pageController = PageController();
  int _selectedIndex = 0;
  String usersName, studentID, facultyID, responderID;
  List<ReportsFetch> _reports;
  List<SosFetch>_sos;
  bool _loading;
  int sosNotif = 0;

  List<Widget> _screens =[
    Home_Announcement(),
    Request_Help(),
    ProfileCM(),
    Safety_Home()
  ];


  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    updateNotifs();
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onItemTapped(int selectedIndex) {
    updateNotifs();
//    _pageController.jumpToPage(selectedIndex);
    _pageController.animateToPage(selectedIndex, duration: Duration(milliseconds: 500), curve: Curves.ease);
  }

  btnNav({ImageIcon icon, Text title}){
    return BottomNavigationBarItem(
        icon: icon,
       title: title,
    );
}
  int notifTotalCount = 0;

  void notificationCounter(){
    for(ReportsFetch temp in _reports){
      if((temp.status == 'RESOLVED' && temp.remarks == false)|| (temp.status == 'ATTENDED' && temp.remarks == false) ){
        notifTotalCount++;
        print(notifTotalCount);
      }
    }
  }

  void SosnotificationCounter(){
    for(SosFetch temp in _sos){
      if((temp.status == 'URGENT RESPONSE' || temp.status == 'NOT YET ATTENDED') ){
        sosNotif++;
        print(sosNotif);
      }
    }
  }




  Future<List<ReportsFetch>> fetchReport() async {
    try {

      final String jsonplaceholder = "${reportsList}getByID/${responderID != null ? responderID : facultyID != null ? facultyID : studentID }";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.body);

      if (200 == response.statusCode) {
        print('something');
        final List<ReportsFetch> announce = usersFromJson(response.body);
        return announce;
      } else {
        return List<ReportsFetch>();
      }
    } catch (e) {
      return List<ReportsFetch>();
    }
  }
  Future<List<SosFetch>> fetchSOS() async {
    try {

      final String jsonplaceholder = "${sosList}getByID/${responderID != null ? responderID : facultyID != null ? facultyID : studentID }";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.body);

      if (200 == response.statusCode) {
        print('something');
        final List<SosFetch> announce = FromJson(response.body);
        return announce;
      } else {
        return List<SosFetch>();
      }
    } catch (e) {
      return List<SosFetch>();
    }
  }




  void updateNotifs(){
      fetchReport().then((reports) {
        setState(() {
          _reports = reports;
          _loading = false;
          print("Dito _reports" + _reports.toString());
        });
      }).then((e)=>   notificationCounter());
      fetchSOS().then((sos){
        setState(() {
          _sos = sos;
          _loading = false;
        });
      }).then((value) => SosnotificationCounter());
  }

  @override
  void initState() {
    print("IM HERE");
    super.initState();
    getID().whenComplete(() => {
      updateNotifs()
    });
  }

  Future<Null> getID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    print(prefs.getString('id'));
    setState(() {
      responderID = prefs.getString("respondersID");
      facultyID = prefs.getString('ids');
      studentID = prefs.getString('id');
    });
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
           title: new Text("Request Help",
              style: TextStyle(
                fontFamily: 'Comfortaa',
                fontSize: 12 ,
                color: _selectedIndex == 1
                    ? kFont
                    : Colors.white,)
          ),
          ),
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
          btnNav(icon: new ImageIcon(AssetImage("assets/icons/ic-first-aid.png"),
            color: _selectedIndex == 3
                ? kFont
                : Colors.white,
          ),
            title: new Text("Safety Guides",
              style: TextStyle(
                fontFamily: 'Comfortaa',
                fontSize: 12,
                color: _selectedIndex == 3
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
            Padding(padding: EdgeInsets.fromLTRB(0,0,0,0),
                child:
                _reports == null ?
                Badge(
                  child: Container(),
                )
                :
                notifTotalCount > 0?Badge(
                  position: BadgePosition(top: 10,end: MediaQuery.of(context).size.width/1.15),
                  badgeContent: Text('',style:TextStyle(fontSize: 10),),
                  child: Container(
                  ),
                  ):Container(
                 ),

                ),sosNotif > 0?Badge(

              position: BadgePosition(top: 10,end: MediaQuery.of(context).size.width/1.15),
              badgeContent: Text('',style:TextStyle(fontSize: 10),),
              child: Container(
              ),
            ):Container(
            ),],
        ),
        drawer:
        HomeDrawer(),
      ),

    );
  }
}
