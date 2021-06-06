import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Safety_GuideLines/widgets/Aid.dart';

import 'firstAid.dart';

class firstAidList extends StatefulWidget {
  @override
  _firstAidListState createState() => _firstAidListState();
}

class _firstAidListState extends State<firstAidList> {

  var type=[
    'Earthquake',
    'Fire Extinguisher Tips',
    '3C',
    'Heimlich Maneuver',
    'Seizure First Aid',
    'Basis First Aid for Wound',
    'Sprain or Strains'
  ];

  var img =
  [
    'assets/images/1/drop_cover_holdon.gif',
    'assets/images/2/how-to-use-a-fire-extinguisher-pass.jpg',
    'assets/images/3/3Cs.png',
    'assets/images/4/heimlich maneuver.png',
    'assets/images/5/Seizure First Aid.png',
    'assets/images/6/basic first aid for wound.png',
    'assets/images/7/Sprain, Strains.png'

  ];
  var imgCard =
  [
    'assets/images/1/drop_cover_holdon.gif',
    'assets/images/2/how-to-use-a-fire-extinguisher-pass.jpg',
    'assets/images/3/3Cs.png',
    'assets/images/4/heimlich maneuver.png',
    'assets/images/5/Seizure First Aid.png',
    'assets/images/6/basic first aid for wound.png',
    'assets/images/7/Sprain, Strains.png'

  ];


  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width * 0.6;
    return Scaffold(
      body:Container(
        child: ListView.builder(
          itemCount: null == img ? 0 : img.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: (){
                showDialogFunc(context, img[index],type[index]);
              },
              child: Card(
                child:Row(
                  children: <Widget>[
                    Container(
                      width: 100,
                      height: 100,
                      child: Image.asset(imgCard[index]),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          type[index],
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                      ],
                      ),),
                  ],
                ),)
            );
          },
        ),
      ),
    );
  }
}

showDialogFunc(context, img, title){
  return showDialog(context: context, barrierDismissible: false,builder: (context){
    return Center(
      child: Material(
        type: MaterialType.transparency,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          padding: EdgeInsets.all(15),
          width: MediaQuery.of(context).size.width * 0.9,
          height: 430,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: SingleChildScrollView(
                  child: Image.asset(img,
                  width: 300,
                  height: 350,),
                ),

              ), SizedBox(
                width: 250.0,
                child: ElevatedButton.icon(
                    icon: Icon(Icons.close),
                    label: Text('CLOSE',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),),
                    style: ElevatedButton.styleFrom(
                        primary: Color(0xFFFEA596E),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)))
                    ),
                    onPressed: ()  {
                       Navigator.pop(context);

                      }),
              ),
            ],
          ),
        ),
      ),
    );
  });
}