import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';

class first_Aid_List extends StatelessWidget {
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
                leading:  Icon(Icons.fire_extinguisher,
                color: Colors.redAccent,
                size: 7.8 * SizeConfig.heightMultiplier,),
                title: Text(
                    'Guides on using the fire extinguisher',
                  style: TextStyle(
                      fontWeight: FontWeight.w400,
                    fontSize: 3.1 * SizeConfig.heightMultiplier
                  ),
                ),
  // TODO FUNCTION na mag-appear yung modal
//                onTap: ,
              ),
            ),
            Card(
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(vertical: 3.9 * SizeConfig.heightMultiplier,
                    horizontal: 4.7 * SizeConfig.widthMultiplier),
                leading: Icon(Icons.help,
                  color: Colors.redAccent,
                  size: 7.8 * SizeConfig.heightMultiplier,),
                title: Text(
                  'How to treat sprain',
                  style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 3.1 * SizeConfig.heightMultiplier
                  ),
                ),
                //          TODO FUNCTION na mag-appear yung modal
//                onTap: ,
              ),
            ),
            Card(
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(vertical: 3.9 * SizeConfig.heightMultiplier,
                    horizontal: 4.7 * SizeConfig.widthMultiplier),
                leading: Icon(Icons.person_pin,
                  color: Colors.redAccent,
                  size: 7.8 * SizeConfig.heightMultiplier),
                title: Text(
                  'How to treat stiff neck',
                  style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 3.1 * SizeConfig.heightMultiplier
                  ),
                ),
//          TODO FUNCTION na mag-appear yung modal
//                onTap: ,
              ),
            ),
            Card(
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(vertical: 3.9 * SizeConfig.heightMultiplier,
                    horizontal: 4.7 * SizeConfig.widthMultiplier),
                leading:  Icon(Icons.fire_extinguisher,
                  color: Colors.redAccent,
                  size: 7.8 * SizeConfig.heightMultiplier,),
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
