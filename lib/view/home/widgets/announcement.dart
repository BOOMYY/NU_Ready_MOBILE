import 'package:flutter/material.dart';


class announcementPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
