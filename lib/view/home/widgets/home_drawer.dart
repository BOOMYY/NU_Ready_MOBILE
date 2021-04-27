import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:nu_ready/view/login_screen/login.dart';
import 'package:nu_ready/view/Chats_UI/mainChatUI.dart';

class HomeDrawer extends StatelessWidget {

//TODO function para sa picture, name, faculty no. and dagdag ng student list na list tile.

  @override
  Widget build(BuildContext context) {
    return Drawer(
      // column holds all the widgets in the drawer
      child: Column(
        children: <Widget>[
          Expanded(
            // ListView contains a group of widgets that scroll inside the drawer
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
                ),
                new ListTile(
                  onTap: () {
                    Navigator.push(
                      context,MaterialPageRoute(builder: (context) => MainChatUI()));
                  },
                  leading: new ImageIcon(AssetImage("assets/icons/ic-inbox-title.png")),
                  title: new Text("Inbox",
//            style: ,)
                  ),
                ),

              ],
            ),
          ),
          // This container holds the align
          Container(
            // This align moves the children to the bottom
              child: Align(
                  alignment: FractionalOffset.bottomCenter,
                  child: Container(
                      child: Column(
                        children: <Widget>[
                          new ListTile(
                            leading: const Icon(CupertinoIcons.square_arrow_left,
                              color: Colors.red,),
                            title: new Text('Log out',
                              style: TextStyle(
                                color: Colors.red,
                              ),
                            ),
                            onTap: () async{
                              Navigator.push(
                                  context,
                                  new MaterialPageRoute(
                                      builder: (context) => new loginPage()));
                            },
                          )
                        ],
                      )
                  )
              )
          )
        ],
      ),
    );
  }
}