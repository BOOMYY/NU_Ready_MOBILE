import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../style_widgets/style.dart';

class evacutaion_plan extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Card(
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(vertical: 3.9 * SizeConfig.heightMultiplier,
                    horizontal: 4.7 * SizeConfig.widthMultiplier),
                title: Text(
                  'Main Building',
                  style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 3.1 * SizeConfig.heightMultiplier
                  ),
                ),
                trailing: Icon(CupertinoIcons.arrow_right,
                    color: kPrimaryColor,
                  size: 10.9 * SizeConfig.heightMultiplier,
                ),
              )
                // TODO FUNCTION na mag-appear yung modal
//                onTap: ,
              ),
            Card(
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(vertical: 3.9 * SizeConfig.heightMultiplier,
                    horizontal: 4.7 * SizeConfig.widthMultiplier),
                title: Text(
                  'JMB Building',
                  style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 3.1 * SizeConfig.heightMultiplier
                  ),
                ),
                trailing: Icon(CupertinoIcons.arrow_right,
                  color: kPrimaryColor,
                  size: 10.9 * SizeConfig.heightMultiplier,
                ),
                //          TODO FUNCTION na mag-appear yung modal
//                onTap: ,
              ),
            ),
            Card(
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(vertical: 3.9 * SizeConfig.heightMultiplier,
                    horizontal: 4.7 * SizeConfig.widthMultiplier),
                title: Text(
                  'Annex Building',
                  style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 3.1 * SizeConfig.heightMultiplier
                  ),
                ),
                trailing: Icon(CupertinoIcons.arrow_right,
                  color: kPrimaryColor,
                  size: 10.9 * SizeConfig.heightMultiplier,
                ),
//          TODO FUNCTION na mag-appear yung modal
//                onTap: ,
              ),
            ),
            Card(
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(vertical: 3.9 * SizeConfig.heightMultiplier,
                    horizontal: 4.7 * SizeConfig.widthMultiplier),
                title: Text(
                  '',
                  style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 3.1 * SizeConfig.heightMultiplier
                  ),
                ),
                //          TODO FUNCTION na mag-appear yung modal
//                onTap: ,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
