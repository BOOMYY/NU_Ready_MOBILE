import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';

class annexBuildingEvac extends StatefulWidget {
  @override
  _annexBuildingEvacState createState() => _annexBuildingEvacState();
}

class _annexBuildingEvacState extends State<annexBuildingEvac> {
  var type=[
    '2nd Floor',
    '3rd Floor',
    '4th Floor',
    '5th Floor',
    '6th Floor',
    '7th Floor',
    '8th Floor',
    '9th Floor',
    '10th Floor',
    '11th Floor',
    '12th Floor',
    '12th Floor',
    '12th Floor',

  ];
  var image=[
//    'assets/images/Annex/Annex 2nd.gif',
//    'assets/images/Annex/Annex 3rd.gif',
//    'assets/images/Annex/Annex 4th.gif',
//    'assets/images/Annex/Annex 5th.gif',
//    'assets/images/Annex/Annex 6th.gif',
//    'assets/images/Annex/Annex 7th.gif',
//    'assets/images/Annex/Annex 8th.gif',
//    'assets/images/Annex/Annex 9th.gif',
//    'assets/images/Annex/Annex 10th.gif',
//    'assets/images/Annex/Annex 11th.gif',
//    'assets/images/Annex/Annex 12th1.gif',
//    'assets/images/Annex/Annex 12th2.gif',
//    'assets/images/Annex/Annex 12th3.gif',

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Annex Building"),
        backgroundColor: kPrimaryColor,
      ),
      body: Container(
          child: ListView.builder(
              itemCount: null == type ? 0 : type.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    showDialogFunc(context, image[index], type[index]);

                  },
                  child: Card(
                    child:Row(
                      children: <Widget>[
                        Container(
                          width: 100,
                          height: 100,
                          child: Image.asset(image[index]),),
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
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
          )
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
          width: MediaQuery.of(context).size.width * 2.0,
          height: 430,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: SingleChildScrollView(

                  child: Image.asset(img,
                    width: 400,
                    height: 300,
                    fit: BoxFit.fitHeight,
                  ),
                ),

              ), SizedBox(
                width: 550.0,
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
