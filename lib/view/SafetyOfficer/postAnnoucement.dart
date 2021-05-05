import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';
import 'package:nu_ready/view/home/widgets/home_drawer.dart';

class postAnnouncementPage extends StatefulWidget {
  @override
  _postAnnouncementPageState createState() => _postAnnouncementPageState();
}

class _postAnnouncementPageState extends State<postAnnouncementPage> {
  final maxLines = 5;
  String _town;
  String name;
  String disasterList;
  String gender;
  String message;
  String _currentType='EARTHQUAKE';

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Widget _buildAlertType(){
    return TextFormField(
      decoration: InputDecoration(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)
              )),
          isDense: true,                      // Added this
          contentPadding: EdgeInsets.all(5),
          hintText: 'E.G ALERT'
      ),
      validator: (String value){
        if(value.isEmpty){
          return 'INPUT TYPE OF ALERT';
        }
      },onSaved: (String value){
      name = value;
    },
    );
  }

  Widget _buildDisasterType(){
    return DropdownButtonFormField(
      value: _currentType,
      onChanged: (String newValue) {
          setState(() {
          _currentType = newValue;
         });
        },
        items: <String>['EARTHQUAKE', 'FIRE', 'BOMB THREAT', 'SUSPICIOUS PERSON']
            .map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        })
            .toList(),
    );
  }

  Widget _buildMessage(){
    return  TextFormField(
        decoration: InputDecoration(
          contentPadding: new EdgeInsets.symmetric(vertical:0 ,horizontal: 10.0),
          hintText: "Enter a message",
          fillColor: Colors.white30,
          filled: true,
        ),
      maxLines: 10,
      minLines: 5,
      validator: (String value){
          if(value.isEmpty){
            return 'PLEASE ENTER SOMETHING';
          }
      },onSaved: (String value){
          message = value;
    }
    );
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
              children: <Widget>[
                Container(
                  padding: EdgeInsets.fromLTRB(40, 0, 40, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text('Recipient',style: TextStyle(fontSize: 12),),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            primary: Colors.white30,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(5)))
                        ),
                        onPressed: () => {

                        }, child: Text(
                        'ALL',style: TextStyle(
                          color: Colors.black
                      ),
                      ),
                      ),
                      SizedBox(height: 10,),
                      Text('Subject',style: TextStyle(fontSize: 12)),
                      SizedBox(height: 10,),
                      _buildAlertType(),
                      SizedBox(height: 10,),
                      Text('Type of Announcement',style: TextStyle(fontSize: 12)),
                      _buildDisasterType(),
                      Text('Message',style: TextStyle(fontSize: 12)),
                      _buildMessage(),
                      ElevatedButton.icon(
                        icon: Icon(Icons.send),
                        label: Text('Post Announcement '),
                        style: ElevatedButton.styleFrom(
                            primary: kPrimaryColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(15)))
                        ),
                        onPressed: ()  {
                          if(!_formKey.currentState.validate()){
                            return 'WALA';
                          }
                          _formKey.currentState.save();
                          print(name);
                          print(_currentType);
                          print(message);
                        },)
                    ],
                  ),
                ),
              ]
          ),
        ),
      ),

    );
  }
}
