import 'package:flutter/material.dart';

class Practice extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff293394),
        centerTitle:true,
        title: Text("ANNOUNCEMENTS"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Card(
              margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
              child: ListTile(
                title: Text(
                    'SAMPLE LANG MUNA MGA BOSS'
                ),
                subtitle: Text("APRIL 4. 2021"),
                trailing: Icon(Icons.house),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class Practice_2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(child: Text("REPORT"),);
  }
}
class Practice_3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(child: Text("SOS"),);
  }
}
class Practice_4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(child: Text("HELP"),);
  }
}
class Practice_5 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(child: Text("GUIDES"),);
  }
}

