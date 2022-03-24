import 'package:badges/badges.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyReport.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyViewProf.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyDrawer.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/Responders/reportsFetching.dart';
import 'package:nu_ready/view/SafetyOfficer/sosFetching.dart';
import 'package:nu_ready/view/Safety_GuideLines/safety.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../constanst.dart';
import 'facultySOS.dart';
import 'home_faculty.dart';
import 'package:http/http.dart' as http;

class facultyHomePage extends StatefulWidget {
  @override
  _facultyHomePageState createState() => _facultyHomePageState();
  static final Route = '/facultyHome';
}

class _facultyHomePageState extends State<facultyHomePage> {
  PageController _pageController = PageController();
  int _selectedIndex = 0;
  List<ReportsFetch> _reports;
  List<SosFetch> _sos;
  int notifTotalCount = 0;
  int sosNotifs = 0;
  String responderID, facultyID, studentID;

  List<Widget> _screens = [
    homeFaculty(),
    facultyReport(),
    facultySOS(),
    facultyViewProfile(),
    Safety_Home()
  ];

  void _onPageChanged(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onItemTapped(int selectedIndex) {
//    _pageController.jumpToPage(selectedIndex);
    _pageController.animateToPage(selectedIndex,
        duration: Duration(milliseconds: 500), curve: Curves.ease);
  }

  btnNav({ImageIcon icon, Text title}) {
    return BottomNavigationBarItem(
      icon: icon,
      title: title,
    );
  }

  @override
  void initState() {
    super.initState();
    getID().whenComplete(() => {updateNotifs()});
  }

  void updateNotifs() {
    fetchReport().then((temp) {
      setState(() {
        _reports = temp;
      });
    }).then((e) => {notificationCounter()});
    fetchSOS().then((sos) {
      setState(() {
        _sos = sos;
      });
    }).then((value) {
      SosnotificationCounter();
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

  void notificationCounter() {
    for (ReportsFetch temp in _reports) {
      if ((temp.status == 'RESOLVED' && temp.remarks == false) ||
          (temp.status == 'ATTENDED' && temp.remarks == false)) {
        notifTotalCount++;
        print("dito total notif" + notifTotalCount.toString());
      }
    }
  }

  void SosnotificationCounter() {
    for (SosFetch temp in _sos) {
      if ((temp.status == 'URGENT RESPONSE' || temp.status == 'ATTENDED')) {
        sosNotifs++;
        print("dito sos notif" + sosNotifs.toString());
      }
    }
  }

  Future<List<ReportsFetch>> fetchReport() async {
    try {
      final String jsonplaceholder =
          "${reportsList}getByID/${responderID != null ? responderID : facultyID != null ? facultyID : studentID}";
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
      final String jsonplaceholder =
          "${sosList}getByID/${responderID != null ? responderID : facultyID != null ? facultyID : studentID}";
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
              icon: Icon(
                Icons.home,
                color: _selectedIndex == 0 ? kFont : Colors.white,
                size: 20,
              ),
              title: new Text("Home",
                  style: TextStyle(
                    fontFamily: 'Comfortaa',
                    fontSize: 12,
                    color: _selectedIndex == 0 ? kFont : Colors.white,
                  )),
            ),

//          REPORT
            btnNav(
              icon: new ImageIcon(
                AssetImage("assets/icons/ic-report.png"),
                color: _selectedIndex == 1 ? kFont : Colors.white,
                size: 20,
              ),
              title: new Text("Report",
                  style: TextStyle(
                    fontFamily: 'Comfortaa',
                    fontSize: 12,
                    color: _selectedIndex == 1 ? kFont : Colors.white,
                  )),
            ),
//          SOS
            btnNav(
              icon: new ImageIcon(
                AssetImage("assets/icons/sos.png"),
                color: _selectedIndex == 2 ? Colors.red : Colors.white,
                size: 50,
              ),
              title: new Text("",
                  style: TextStyle(
                    fontFamily: 'Comfortaa',
                    fontSize: 0,
                    color: _selectedIndex == 2 ? kFont : Colors.white,
                  )),
            ),
//          REQUEST HELP
            btnNav(
              icon: new ImageIcon(
                AssetImage("assets/icons/ic-request-help.png"),
                color: _selectedIndex == 3 ? kFont : Colors.white,
              ),
              title: new Text("View Profile",
                  style: TextStyle(
                    fontFamily: 'Comfortaa',
                    fontSize: 12,
                    color: _selectedIndex == 3 ? kFont : Colors.white,
                  )),
            ),
//          SAFETY GUIDES
            btnNav(
              icon: new ImageIcon(
                AssetImage("assets/icons/ic-first-aid.png"),
                color: _selectedIndex == 4 ? kFont : Colors.white,
              ),
              title: new Text("Safety Guides",
                  style: TextStyle(
                    fontFamily: 'Comfortaa',
                    fontSize: 10,
                    color: _selectedIndex == 4 ? kFont : Colors.white,
                  )),
            ),
          ],
        ),
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          backgroundColor: kPrimaryColor,
          title: Text(
            "NU-Ready",
            style: TextStyle(
              fontFamily: 'Comfortaa',
              color: kFont,
              fontSize: 16,
            ),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
              child: _reports == null
                  ? Badge(
                      child: Container(),
                    )
                  : notifTotalCount > 0
                      ? Badge(
                          position: BadgePosition(
                              top: 10,
                              end: MediaQuery.of(context).size.width / 1.15),
                          badgeContent: Text(
                            '',
                            style: TextStyle(fontSize: 10),
                          ),
                          child: Container(),
                        )
                      : Container(),
            ),
            sosNotifs > 0
                ? Badge(
                    position: BadgePosition(
                        top: 10, end: MediaQuery.of(context).size.width / 1.15),
                    badgeContent: Text(
                      '',
                      style: TextStyle(fontSize: 10),
                    ),
                    child: Container(),
                  )
                : Container()
          ],
        ),
        drawer: FacultyDrawer(),
      ),
    );
  }
}
