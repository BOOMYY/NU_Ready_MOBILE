import 'package:flutter/material.dart';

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
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
//                    TODO DITO YUNG NAME AND STUDENT. no
                    Text('Steve Rogers\n2018-123456',
//                    style: ,
                    ),
                    const SizedBox(height: 4),
//                    Text('2018-123456',
////                    style: ,
//                    ),
                  ],
              ),
            ),
          ],
        ),
          ),
          new ListTile(
            leading: new Icon(Icons.message_sharp),
            title: new Text("Inbox",
//            style: ,)
            ),
          ),
          SizedBox(height: 330),

          new ListTile(
            leading: new Icon(Icons.logout,
            color: Colors.red,
            ),
            title: new Text('Log out',
              style: TextStyle(
                color: Colors.red,
              ),
//            style:,)
            ),
          )
        ],
      ),
    );
  }
}


