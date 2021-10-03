import 'package:flutter/material.dart';
import 'package:nu_ready/view/report/widgets/report.dart';

class safeUnsafe extends StatefulWidget {
  @override
  _safeUnsafeState createState() => _safeUnsafeState();
}

class _safeUnsafeState extends State<safeUnsafe> {


  Future<void> _showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sign in'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListBody(
                  children: const <Widget>[
//                    Icon(Icons.email,size: 24.0,),
                    SizedBox(height: 10.0,),
                    Text('Are you sure you want to sign in?'),
                  ],
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Sign in'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return AlertDialog(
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
                    },child: Text('I AM SAFE'),
                      style:  ElevatedButton.styleFrom(
                        primary: Colors.green,
                      ),),
                  ),
                  SizedBox(
                    width: 200,
                    child: ElevatedButton(onPressed: (){
                      showDialog(
                          context: context,
                          builder: (_) {
                            return buldingFloor();
                          });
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
    );

  }
}
//
//void safeDialog(BuildContext context){
//  var dialog = AlertDialog(
//    backgroundColor: Colors.green[100],
//    title: Text("STATUS UPDATED"),
//
//  );
//  showDialog(context: context,
//      builder: (BuildContext context){
//        return dialog;
//      });
//}
//void notSafeDialog(BuildContext context){
//  String message;
//  var dialog = AlertDialog(
//    backgroundColor: Colors.red[100],
//    title: Center(child: Text("I AM NOT SAFE")),
//    actions: <Widget>[
//      Center(
//        child: Column(
//          children: <Widget>[
//            SizedBox(
//              width: 200,
//              child: TextFormField(
//                  decoration: InputDecoration(
//                    contentPadding: new EdgeInsets.symmetric(vertical:0 ,horizontal: 10.0),
//                    hintText: "Enter a message",
//                    fillColor: Colors.white30,
//                    filled: true,
//                  ),
//                  maxLines: 10,
//                  minLines: 5,
//                  validator: (String value){
//                    if(value.isEmpty){
//                      return 'PLEASE ENTER SOMETHING';
//                    }
//                  },onSaved: (String value){
//                message = value;
//              }
//              ),
//            ),
//            ElevatedButton(onPressed: (){
//
//            }, child: Text('Send'),
//                style: ElevatedButton.styleFrom(
//                  primary: Colors.red,
//                ))
//          ],
//        ),
//      )
//    ],
//  );
//  showDialog(context: context,
//      builder: (BuildContext context){
//        return dialog;
//      });
//}

class buldingFloor extends StatefulWidget {
  @override
  _buldingFloorState createState() => _buldingFloorState();
}

class _buldingFloorState extends State<buldingFloor> {
  List<String> currentBldg =['Main Building', 'Annex', 'JMB'];
  List<String> floors = ['1st', '2nd', '3rd', '4th', '5th', '6th', '7th', '8th','9th','10th','11th','12th','13th','14th'];

  String selectedBldg;
  String selectedFlr;
  List<String>FloorList=['1st', '2nd', '3rd', '4th', '5th', '6th', '7th', '8th','9th','10th','11th','12th'];
  Report report = Report('','','','','','','','','Main Building','1st Floor');
  String flr;



  Widget _buildBldgType(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        child: SizedBox(
          width: 300,
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              hintText: "Select building*",
              contentPadding: EdgeInsets.all(10.0),
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: const BorderRadius.all(
                  const Radius.circular(5.0),
                ),
              ),),
            value: selectedBldg,
            onChanged: (val){
              selectedBldg = val;
              report.building  = selectedBldg;
              if(selectedBldg == currentBldg[0]){
                FloorList = floors.sublist(0,floors.length-2);
                print(report.building);
              }else if(selectedBldg == currentBldg[1]){
                FloorList = floors.sublist(0,floors.length);
                print(report.building);
              }else if(selectedBldg == currentBldg[2]){
                FloorList = floors.sublist(0,floors.length-9);

                print(report.building);
              }else{
                FloorList = [];
              }
              print(FloorList);
              setState(() {
                selectedFlr='1st';
                print(selectedBldg);
              });
            },
            validator: (String value){
              if(value==null){
                return 'Please select a building';
              }
            },
            items: currentBldg
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text('$value'),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildFloor(){

    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        child: SizedBox(
          width: 300,
          child: DropdownButtonFormField(
            decoration: InputDecoration(
              hintText: "Select floor level*",
              contentPadding: EdgeInsets.all(10.0),
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: const BorderRadius.all(
                  const Radius.circular(5.0),
                ),
              ),),
            value: selectedFlr,
            onChanged: (String newValue){
              setState((){
                selectedFlr = newValue;
                report.floor = newValue;
                print(selectedFlr);

              });
            },
            validator: (String value){
              if(value==null){
                return 'Please select a building';
              }
            },
            items: FloorList.map((e){
              return DropdownMenuItem<String>(
                value: e,
                child: Text('$e'),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _showExit(){
    return AlertDialog(
      title: const Text('Emergency Exit'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              child: Image.asset('assets/images/${selectedBldg}/${selectedBldg} ${selectedFlr}.gif'),
            ),
          ],
        ),
      ),
      actions: <Widget>[

      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Select Floor and Building'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: _buildBldgType(),
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: _buildFloor(),
            ),
          ],
        ),
      ),
      actions: <Widget>[
        TextButton(
          child: const Text('Submit'),
          onPressed: () async {
            showDialog(
                context: context,
                builder: (_) {
                  return _showExit();
                });

          },
        ),

      ],
    );
  }
}
