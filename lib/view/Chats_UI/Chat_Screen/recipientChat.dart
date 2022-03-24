import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Chats_UI/Chat_Screen/chat_screen.dart';
import 'package:nu_ready/view/Chats_UI/Recent_Chat/conversationFetch.dart';
import 'package:nu_ready/view/Faculty/widgets/facultyCons.dart';
import 'package:nu_ready/view/Modal/studentStatus.dart';
import 'package:nu_ready/view/Responders/responders.dart';
import 'package:nu_ready/view/SafetyOfficer/disasterCons.dart';
import 'package:nu_ready/view/SafetyOfficer/officerCons.dart';
import 'package:nu_ready/view/signup_screen/student.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../constanst.dart';

class recipientChat extends StatefulWidget {
  @override
  _recipientChatState createState() => _recipientChatState();
}

class _recipientChatState extends State<recipientChat> {
  http.Response response;

  var newMessageController = TextEditingController();
  var recipientController = TextEditingController();

  String newMessage;

  String recipient;
  String recipientID;
  String id,ids,usersName,respondersID,officerID,currentUserName,names;
  String friendName;
  String currentUser;
  String conversationID;

  void initState() {
    super.initState();
    fetchData();
    getCurrentUser().then((user) {
      setState(() {
        currentUser = user;
        //user;
      });
    });
  }


  Future<Null> getUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString("id");
      names = prefs.getString("name");
    });

  }

  Future<Null> getFacultyID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      ids=prefs.getString("ids");
      usersName=prefs.getString('fullname');
    });
  }
  Future<Null> getResponders() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      respondersID=prefs.getString("respondersID");
      usersName=prefs.getString('fullname');
    });

  }
  Future<Null> getOfficerID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      officerID=prefs.getString('officerID');
      usersName=prefs.getString('fullname');
    });
  }

  String date() {
    DateTime now = new DateTime.now();
    String formatDate = DateFormat('MMM-dd-yyyy').format(now);
    print(formatDate);
    return formatDate.toString();
  }
  void fetchData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    getUserName();
    getFacultyID();
    getResponders();
    getOfficerID();
    final response = await http.get(Uri.parse(
        '${disasterMode}'));
    Disaster disaster = Disaster.fromJson(json.decode(response.body));
    final safe = await http.get(Uri.parse('${safeNotSafe}${id!=null?id:ids!=null?ids:respondersID!=null?respondersID:officerID!=null?officerID:''}'));
    print(disaster.disaster);
    print("pumpasok sa safe.body ${safe.body.contains(date())}");

    print(prefs.getBool('one'));
    if (response.statusCode == 200) {
      print("ditoooooooooo pumapasok");
      print(safe.body);
      if (disaster.disaster == true && (!safe.body.contains(date()))) {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          await showDialog<String>(
            barrierDismissible: false,
            context: context,
            builder: (BuildContext context) =>
            new safeUnsafe(
            ),
          );
        });
      } else {

      }
    }
  }

  Future<String> getCurrentUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String currentUser;

    if (prefs.getString('id') != null) {
      currentUser = prefs.getString('id');
    } else if (prefs.getString('ids') != null) {
      currentUser = prefs.getString('ids');
    } else if (prefs.getString('officerID') != null) {
      currentUser = prefs.getString('officerID');
    } else {
      currentUser = prefs.getString('respondersID');
    }
    return currentUser;
  }

  Future<bool> checkIfConvoExist(recipientID) async {
    try {
      final String jsonplaceholder = "${conversationList}";
      final response = await http.get(Uri.parse(jsonplaceholder));

      if (200 == response.statusCode) {
        final List<ConversationFetch> conversation =
            conversationFromJson(response.body);

        for (ConversationFetch convo in conversation) {
          if ((convo.members[0] == currentUser &&
                  convo.members[1] == recipientID) ||
              (convo.members[1] == currentUser &&
                  convo.members[0] == recipientID)) {
            setState(() {
              conversationID = convo.conversationID;
            });
            return true;
          }
        }
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future saveConversation() async {
    Map data = {"senderId": currentUser, "receiverId": recipientID};

    String body = json.encode(data);
    http.Response response = await http.post(
      Uri.parse('${conversationList}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print('xxxxx' + response.body);
    print(response.statusCode);
    if (response.statusCode == 200) {
      ConversationFetch conversationFetch =
          ConversationFetch.fromJson(json.decode(response.body));
      setState(() {
        conversationID = conversationFetch.conversationID;
      });
      print('NEWCONVERSATIONID: ' + conversationID);
      Fluttertoast.showToast(
          msg: "Conversation created successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
    } else {
      Fluttertoast.showToast(
          msg: "Creation failed",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }

  Future saveMessage() async {
    Map data = {
      "conversationId": conversationID,
      "sender": currentUser,
      "text": newMessage
    };

    String body = json.encode(data);
    http.Response response = await http.post(
      Uri.parse('${messageList}'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response.body);
    if (response.statusCode == 200) {}
  }

  Future<Student> findByEmail() async {
    Map data = {
      "email": recipient,
    };
    String body = json.encode(data);
    response = await http.post(
      Uri.parse('${usersList}findEmail'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    if (json.decode(response.body) != null) {
      StudentFetch studentFetch =
          StudentFetch.fromJson(json.decode(response.body));
      setState(() {
        recipientID = studentFetch.id;
        friendName = '${studentFetch.fname} ${studentFetch.lname}';
      });
    }
  }

  Future<Faculty> saves() async {
    Map data = {
      "email": recipient,
    };

    String body = json.encode(data);
    response = await http.post(
      Uri.parse('${facultyList}findEmail'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(response);
    print(json.decode(response.body));
    if (json.decode(response.body) != null) {
      FacultyFetch facultyFetch =
          FacultyFetch.fromJson(json.decode(response.body));
      setState(() {
        recipientID = facultyFetch.id;
        friendName = '${facultyFetch.fname} ${facultyFetch.lname}';
      });
    }
  }

  Future<Officer> officerSave() async {
    Map data = {
      "email": recipient,
    };

    String body = json.encode(data);
    response = await http.post(
      Uri.parse('${officerList}findEmail'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );
    print(json.decode(response.body));
    if (json.decode(response.body) != null) {
      OfficerFetch officerFetch =
          OfficerFetch.fromJson(json.decode(response.body));
      setState(() {
        recipientID = officerFetch.id;
        friendName = '${officerFetch.fname} ${officerFetch.lname}';
      });
    }
  }

  Future<Officer> respondersSave() async {
    Map data = {
      "email": recipient,
    };

    String body = json.encode(data);
    response = await http.post(
      Uri.parse('${respondersList}findEmail'),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: body,
    );

    if (json.decode(response.body) != null) {
      RespondersFetch respondersFetch =
          RespondersFetch.fromJson(json.decode(response.body));
      setState(() {
        recipientID = respondersFetch.id;
        friendName = '${respondersFetch.fname} ${respondersFetch.lname}';
      });
    }
  }

  _buildMessageComposer() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      height: 70.0,
      color: Colors.white,
      child: Row(
        children: <Widget>[
          IconButton(icon: Icon(Icons.message), iconSize: 25.0, onPressed: () {}),
          Expanded(
              child: TextField(
            controller: newMessageController,
            textCapitalization: TextCapitalization.sentences,
            onChanged: (value) {
              setState(() {
                newMessage = value;
              });
            },
            decoration:
                InputDecoration.collapsed(hintText: 'Send a message....'),
          )),
          IconButton(
              icon: Icon(Icons.send),
              iconSize: 25.0,
              onPressed: () {
                if (!(recipient == null)) {
                  findByEmail().then((value) => saves().then((value) =>
                      officerSave().then((value) =>
                          respondersSave().then((value) {
                            if (!(recipientID == null)) {
                              checkIfConvoExist(recipientID).then((value) => {
                                    if (value){
                                        if (!(newMessage == null)){
                                            setState(() {
                                              saveMessage().then((value) => Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              ChatScreen(
                                                                  friendName,
                                                                  conversationID,
                                                                  currentUser)))
                                                  .whenComplete(() =>
                                                      Navigator.pop(context)));
                                            })
                                          }else{
                                            Fluttertoast.showToast(
                                                msg: "Please enter a message",
                                                toastLength: Toast.LENGTH_SHORT,
                                                gravity: ToastGravity.BOTTOM,
                                                backgroundColor: Colors.red,
                                                textColor: Colors.white,
                                                fontSize: 16.0)
                                          },
                                      }
                                    else
                                      {
                                        if (!(newMessage == null))
                                          {
                                            print(newMessage),
                                            setState(() {
                                              saveConversation().then((val) {
                                                saveMessage().then((value) => Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                ChatScreen(
                                                                    friendName,
                                                                    conversationID,
                                                                    currentUser)))
                                                    .whenComplete(() =>
                                                        Navigator.pop(
                                                            context)));
                                              });
                                            })
                                          }
                                        else
                                          {
                                            Fluttertoast.showToast(
                                                msg: "Please enter a message",
                                                toastLength: Toast.LENGTH_SHORT,
                                                gravity: ToastGravity.BOTTOM,
                                                backgroundColor: Colors.red,
                                                textColor: Colors.white,
                                                fontSize: 16.0)
                                          }
                                      }
                                  });
                            } else {
                              recipientController.clear();
                              Fluttertoast.showToast(
                                  msg: "Recipient not found",
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.BOTTOM,
                                  backgroundColor: Colors.red,
                                  textColor: Colors.white,
                                  fontSize: 16.0);
                            }
                          }))));

//              findByEmail().then((value){
//                if(!(recipientID == null)){
//                  print(recipientID);
//                  print(friendName);
//                  print(currentUser);
//                  if(!(newMessage == null)){
//                    print(newMessage);
//                    setState(() {
//                      saveConversation().then((val){
//                        saveMessage().then((value) =>
//                            Navigator.push(
//                                context,MaterialPageRoute(builder: (context) => ChatScreen(friendName, conversationID,currentUser))).whenComplete(() => Navigator.pop(context)));
//                    });
//
//                    });
//                  }else{
//                    Fluttertoast.showToast(
//                        msg: "Please enter a message",
//                        toastLength: Toast.LENGTH_SHORT,
//                        gravity: ToastGravity.BOTTOM,
//                        backgroundColor: Colors.red,
//                        textColor: Colors.white,
//                        fontSize: 16.0);
//                  }
//                }else{
//                  recipientController.clear();
//                  Fluttertoast.showToast(
//                      msg: "Recipient not found",
//                      toastLength: Toast.LENGTH_SHORT,
//                      gravity: ToastGravity.BOTTOM,
//                      backgroundColor: Colors.red,
//                      textColor: Colors.white,
//                      fontSize: 16.0);
//                }
//              });
                } else {
                  Fluttertoast.showToast(
                      msg: "Recipient cannot be empty",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                      backgroundColor: Colors.red,
                      textColor: Colors.white,
                      fontSize: 16.0);
                }

//                if(!newMessage.isEmpty){
//                  save().then((value) {
//                    setState(() {
//                      newMessageController.clear();
//                    });
//                  });
//                }
              }),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("New Message"),
        backgroundColor: kPrimaryColor,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: <Widget>[
            Expanded(
              child: Container(
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: TextFormField(
                        controller: recipientController,
                        onChanged: (value) {
                          setState(() {
                            recipient = value;
                          });
                        },
                        decoration: InputDecoration(
                          contentPadding: new EdgeInsets.symmetric(
                              vertical: 10.0, horizontal: 10.0),
                          hintText: "To:",
                          fillColor: Colors.white30,
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: const BorderRadius.all(
                              const Radius.circular(5.0),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
//                child: ListView.builder(
//                  itemCount: null == _messages?0: _messages.length,
//                  itemBuilder: (BuildContext context,int index){
//                    final MessagesFetch message = _messages[index];
//                    bool isMe = message.senderID == currentUser;
//                    return _buildMessage(message, isMe);
//                  },
//                ),
              ),
            ),
            _buildMessageComposer()
          ],
        ),
      ),
    );
  }
}
