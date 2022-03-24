import 'package:badges/badges.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/view/Responders/reportsFetching.dart';
import 'package:nu_ready/view/Responders/respondersDrawer.dart';
import 'package:nu_ready/view/Responders/respondersHome.dart';
import 'package:nu_ready/view/Responders/respondersReport.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Responders/respondersSOS.dart';
import 'package:nu_ready/view/Responders/respondersViewProf.dart';
import 'package:nu_ready/view/SafetyOfficer/safetySafeOrNotCons.dart';
import 'package:nu_ready/view/SafetyOfficer/sosFetching.dart';
import 'package:nu_ready/view/Safety_GuideLines/safety.dart';
import 'package:http/http.dart' as http;

import '../constanst.dart';

class respondersHomePage extends StatefulWidget {
  @override
  _respondersHomePageState createState() => _respondersHomePageState();
  static final Route = '/officerHome';
}





class _respondersHomePageState extends State<respondersHomePage> {
  PageController _pageController = PageController();
  int _selectedIndex = 0;
  int safeNotSafeCount = 0;
  int helpRequestCount = 0;
  List<ReportsFetch> _reports;
  List<SafeOrUnsafeFetch> _safeStat;
  List<SosFetch> _helpReq;
  List<Widget> _screens =[
    respondersHome(),
    respondersReport(),
    respondersSOS(),
    respondersViewProfile(),
    Safety_Home()
  ];

  void _onPageChanged(int index) {
    setState(() {
      reportsCount=0;
      _selectedIndex = index;
      updateNotifs();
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
  int reportsCount = 0;

  void notificationCounter(){
    for(ReportsFetch temp in _reports){
      if(!(temp.status == 'RESOLVED' || temp.status == 'ATTENDED')){
        reportsCount++;
        print(reportsCount);
      }
    }
  }

  Future<List<ReportsFetch>> fetchReport() async {
    try {

      final String jsonplaceholder = "${reportsList}";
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
  void updateNotifs(){
    fetchReport().then((reports) {
      setState(() {
        _reports = reports;
        print("Dito _reports" + _reports.toString());
      });
    }).then((e)=>   notificationCounter());
    fetchHelpRequest().then((helpRequest){
      setState(() {
        _helpReq = helpRequest;
      });
    }).then((e) => helpRequestCounter());
    fetchSafeUnsafe().then((safeUnsafe) {
      _safeStat = safeUnsafe;
    }).then((e) => safeNotSafeCounter());
  }

  void safeNotSafeCounter() {
    for (SafeOrUnsafeFetch temp in _safeStat) {
      if (!(temp.status == 'RESOLVED' || temp.status == 'ATTENDED')) {
        safeNotSafeCount++;
        print(safeNotSafeCount);
      }
    }
  }

  Future<List<SafeOrUnsafeFetch>> fetchSafeUnsafe() async {
    try {
      final String jsonplaceholder = "$safeNotSafe";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.body);

      if (200 == response.statusCode) {
        print('something');
        final List<SafeOrUnsafeFetch> announce = usersFromJsons(response.body);
        return announce;
      } else {
        return List<SafeOrUnsafeFetch>();
      }
    } catch (e) {
      return List<SafeOrUnsafeFetch>();
    }
  }

  void helpRequestCounter() {
    for (SosFetch temp in _helpReq) {
      if (!(temp.status == 'RESOLVED' || temp.status == 'ATTENDED')) {
        helpRequestCount++;
        print(helpRequestCount);
      }
    }
  }

  Future<List<SosFetch>> fetchHelpRequest() async {
    try {
      final String jsonplaceholder = "$sosList";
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


  @override
  void initState() {
    print("State Started");
    super.initState();
    updateNotifs();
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
            Padding(padding: EdgeInsets.fromLTRB(0,0,0,0),
              child:
              _reports == null ?
              Badge(
                child: Container(),
              )
                  :
              reportsCount > 0?Badge(
                position: BadgePosition(top: 10,end: MediaQuery.of(context).size.width/1.15),
                badgeContent: Text('',style:TextStyle(fontSize: 10),),
                child: Container(
                ),
              ):Container(
              ),

            ),safeNotSafeCount > 0?Badge(

              position: BadgePosition(top: 10,end: MediaQuery.of(context).size.width/1.15),
              badgeContent: Text('',style:TextStyle(fontSize: 10),),
              child: Container(
              ),
            ):Container(
            ),
            helpRequestCount > 0?Badge(

              position: BadgePosition(top: 10,end: MediaQuery.of(context).size.width/1.15),
              badgeContent: Text('',style:TextStyle(fontSize: 10),),
              child: Container(
              ),
            ):Container(
            ),],
        ),
        drawer:
        respondersDrawer(),
      ),

    );
  }
}