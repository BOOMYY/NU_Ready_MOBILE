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
                height: 55,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const SizedBox(width: 5),
                    Text("Press and Hold for 3 seconds to activate",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 23,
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
                  Image.asset("assets/icons/sos-button.png", height: 400,),
            ),
            //TODO CONTEXT: WILL APPEAR ONLY AFTER CLICKING SO DAPAT NA-KAHIDE MUNA
            Text("Looking for help!!!",
              style: TextStyle(
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
              ),),
            //TODO LOCATION: WILL APPEAR ONLY AFTER CLICKING SO DAPAT NA-KAHIDE MUNA
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_on,
                  color: Colors.red,
                ),
                Text("Location here",
                  style: TextStyle(
                    fontSize: 20,
                  ),),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
