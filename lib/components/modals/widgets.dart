import 'package:flutter/material.dart';
//import 'package:nu_ready/view/modals/alert_modals.dart';

class customDialog extends StatelessWidget{
  final String title;

  customDialog({this.title});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: dialogContent(context),
    );
  }
  dialogContent(BuildContext context){
    return Stack(
      children: <Widget>[
        Container(
          padding: EdgeInsets.only(
            top: 100,
            bottom: 80,
            right: 80,
            left: 80,
          ),
          margin: EdgeInsets.only(
            top: 50,
          ),
          decoration: BoxDecoration(
            color: Colors.redAccent,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(17),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10.0,
                offset: Offset(0.0,10.0),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                title,
                style: TextStyle(fontSize: 23.0),
              ),
              SizedBox(
                height: 16.0,
              ),
              RaisedButton(
                child: Text("i am safe"),
              ),
              RaisedButton(
                child: Text("i am not safe"),
              ),
              ImageIcon(
                AssetImage("assets/icons/alert.png"),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
