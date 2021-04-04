import 'package:flutter/material.dart';

class first_Aid_List extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10.0),
      child:  Card(
        child: ListTile(
        leading: Icon(
        Icons.announcement_rounded),
          title: Text("Guides on Using Fire Extinguisher"),
        ),
      ),

    );
  }
}
