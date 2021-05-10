import 'package:flutter/material.dart';

class safeUnsafe extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AlertDialog(
        backgroundColor: Colors.red[100],
        title: Text("REPORT SAFETY STATUS"),
        actions: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Center(
                  child: Column(

                    children: <Widget>[
                      SizedBox(
                        width: 200,
                        child: ElevatedButton(onPressed: (){
                          safeDialog(context);
                        },child: Text('I AM SAFE'),
                          style:  ElevatedButton.styleFrom(
                              primary: Colors.green,
                          ),),
                      ),
                      SizedBox(
                        width: 200,
                        child: ElevatedButton(onPressed: (){
                          notSafeDialog(context);
                        },child: Text('I AM NOT SAFE'),
                          style: ElevatedButton.styleFrom(
                            primary: Colors.red,
                          ),
                        ),
                      )
                    ],
                  ),

                ),

            ],
          )

        ],
      ),
    );
  }
}
  void safeDialog(BuildContext context){
    var dialog = AlertDialog(
      backgroundColor: Colors.green[100],
      title: Text("STATUS UPDATED"),

    );
        showDialog(context: context,
        builder: (BuildContext context){
          return dialog;
        });
  }
  void notSafeDialog(BuildContext context){
    String message;
    var dialog = AlertDialog(
      backgroundColor: Colors.red[100],
      title: Center(child: Text("I AM NOT SAFE")),
      actions: <Widget>[
        Center(
          child: Column(
            children: <Widget>[
              SizedBox(
                width: 200,
                child: TextFormField(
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
    ),
              ),
              ElevatedButton(onPressed: (){

              }, child: Text('Send'),
              style: ElevatedButton.styleFrom(
                primary: Colors.red,
              ))
            ],
          ),
        )
      ],
    );
    showDialog(context: context,
        builder: (BuildContext context){
          return dialog;
        });
  }
