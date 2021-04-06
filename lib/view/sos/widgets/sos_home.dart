import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/style.dart';

class Sos_Home extends StatefulWidget {
  @override
  _Sos_HomeState createState() => _Sos_HomeState();
}

class _Sos_HomeState extends State<Sos_Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget> [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                color: gray,
                height: 10 * SizeConfig.heightMultiplier,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(width: 1.5 * SizeConfig.widthMultiplier),
                    Text("Press and Hold for 3 seconds to activate",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 2.8 * SizeConfig.textMultiplier,
                          fontWeight: FontWeight.w500,
                      ),),
                  ],
                ),
              ),
            ),
            //TODO SOS BUTTON HERE
            FlatButton(
                onPressed: (){
                  debugPrint('SOS clicked!');
                },
                child:
                  Image.asset("assets/icons/sos-button.png", height: 80 * SizeConfig.imageSizeMultiplier,),
            ),
            //TODO CONTEXT: WILL APPEAR ONLY AFTER CLICKING SO DAPAT NA-KAHIDE MUNA
            Text("Looking for help!!!",
              style: TextStyle(
                  fontSize: 5 * SizeConfig.textMultiplier,
                  fontWeight: FontWeight.bold,
              ),),
            //TODO LOCATION: WILL APPEAR ONLY AFTER CLICKING SO DAPAT NA-KAHIDE MUNA
            SizedBox(height: 5 * SizeConfig.heightMultiplier),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_on,
                  color: Colors.red,
                ),
                Text("Location here",
                  style: TextStyle(
                    fontSize: 3 * SizeConfig.textMultiplier,
                  ),),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
