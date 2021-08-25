import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Responders/reportsFetching.dart';
import 'package:http/http.dart' as http ;

class reportsPage extends StatefulWidget {
  @override
  _reportsPageState createState() => _reportsPageState();
}

class _reportsPageState extends State<reportsPage> {
  List data;
  List<ReportsFetch> _reports;
  bool _loading;

  @override
  void initState() {
    super.initState();
    _loading = true;
    fetchAnnouncement().then((reports) {
      setState(() {
        _reports = reports;
        _loading = false;
      });
    });
  }
  Future<List<ReportsFetch>> fetchAnnouncement() async {
    try {
      final String jsonplaceholder = "http://192.168.254.198:3000/report";
      final response = await http.get(Uri.parse(jsonplaceholder));
      print(response.body);

      if(200 == response.statusCode){
        final List<ReportsFetch> announce = usersFromJson(response.body);
        return announce;
      } else{
        return List<ReportsFetch>();
      }}catch(e){
      return List<ReportsFetch>();
    }
  }
  Future<Null> _refreshAnnouncement() async {
    return fetchAnnouncement().then((reports) {
      setState(() {
        _reports = reports;
        _loading = false;
      });
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: Text(
          "Reports"
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _refreshAnnouncement,
        child: Container(
          child: _reports?.isEmpty??true?
              Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Image.asset('assets/images/1/empty_announcement.png',height: 250,width: 250,),
                      Text("No announcement for today",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black54,
                        ),),
                      Text("Enjoy the class",style: TextStyle(color: Colors.grey,fontSize: 14),),
                    ],
                  ),
                ),
              ):ListView.builder(
              itemCount: null==_reports?0:_reports.length,
              itemBuilder: (context, index){
                ReportsFetch reports = _reports[index];
                print(reports.ID);
                print(reports.id);
                return Card(

                  child: Column(
                      children: <Widget>[
                        CustomListItemTwo(
                          thumbnail: Container(
                            decoration:
                            BoxDecoration(
                              image: DecorationImage(
                                image:  new ExactAssetImage('assets/images/red.png')
                              ),
                              //color: (user.severity == 'EXTREMELY SEVERE' ? Colors.red : user.severity == 'SEVERE' ? Colors.yellow : Colors.white),
                            ),
                          ),
                          announcementType: reports.report,
                          subject: reports.possibleReport,
                          message: reports.message,
                          publishDate: reports.date,
                          publishTime: reports.time,
                        ),]
                  ),
                );
           },
        ),
      ),
      ),
    );
  }
}
class CustomListItemTwo extends StatefulWidget {
  CustomListItemTwo({
    Key key,
    this.thumbnail,
    this.announcementType,
    this.subject,
    this.message,
    this.publishDate,
    this.publishTime,
  }) : super(key: key);

  final Widget thumbnail;
  final String announcementType;
  final String subject;
  final String message;
  final String publishDate;
  final String publishTime;

  @override
  _CustomListItemTwoState createState() => _CustomListItemTwoState();
}

class _CustomListItemTwoState extends State<CustomListItemTwo> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: SizedBox(
        height: 100,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AspectRatio(
              aspectRatio: 1.0,
              child: widget.thumbnail,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20.0, 0.0, 2.0, 0.0),
                child: _ArticleDescription(
                  announcementType: widget.announcementType,
                  subject: widget.subject,
                  message: widget.message,
                  publishDate: widget.publishDate,
                  publishTime: widget.publishTime,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _ArticleDescription extends StatefulWidget {
  const _ArticleDescription({
    Key key,
    this.announcementType,
    this.subject,
    this.message,
    this.publishDate,
    this.publishTime,
  }) : super(key: key);

  final String announcementType;
  final String subject;
  final String message;
  final String publishDate;
  final String publishTime;

  @override
  __ArticleDescriptionState createState() => __ArticleDescriptionState();
}

class __ArticleDescriptionState extends State<_ArticleDescription> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                widget.announcementType,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
              const Padding(padding: EdgeInsets.only(bottom: 2.0)),
              Text(
                widget.subject,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const Padding(padding: EdgeInsets.only(bottom: 2.0)),
              Text(
                widget.message,
                style: const TextStyle(
                  fontSize: 12.0,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              Text(
                '${widget.publishDate} - ${widget.publishTime}',
                style: const TextStyle(
                  fontSize: 12.0,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}