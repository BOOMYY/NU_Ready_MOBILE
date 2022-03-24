import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/home/widgets/termsConditionDrawer.dart';
import 'package:nu_ready/view/signup_screen/termsAndCondition.dart';


class dataPrivacyStud extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(height: 20,),
              Container(
                child:
                Image.asset("assets/icons/circle_logo.png"),
                height: 70.0,
                width: 70.0,
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.blue,width: 2),
                  borderRadius:BorderRadius.circular(5),
                ),
                width: MediaQuery.of(context).size.width/1.2,
                height: MediaQuery.of(context).size.height/1.4,
                child: Padding(
                  padding: EdgeInsets.all(5),
                  child: Column(
                    children: [
                      termsConditionDrawer(),
                    ],
                  ),
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width/1.2,
                child: ElevatedButton(onPressed: (){
                  Navigator.pop(context);
                }, child: Text(
                  'Close'
                ),style: ElevatedButton.styleFrom(
                    primary: Colors.blue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(5.0)))
                ),),
              )
            ],
          ),
        ),
      ),
    );
  }
}
