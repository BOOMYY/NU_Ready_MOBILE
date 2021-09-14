import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';
import 'package:nu_ready/view/Safety_GuideLines/widgets/mainBuildingEvac.dart';

import 'firstAid.dart';

class covidGuideList extends StatefulWidget {
  @override
  _covidGuideListState createState() => _covidGuideListState();
}

class _covidGuideListState extends State<covidGuideList> {

  var type=[
    'HOW TO PROTECT YOURSELF FROM COVID-19',
    'SAFER CHOICE',
    'WHAT TO DO WHEN YOU KNOW YOU HAVE COVID-19',
    'COVID-19 MAY INCUBATE FOR DAYS AFTER EXPOSURE',
    'WHAT TO DO IF YOU FEEL UNWELL',
    'COVID-19 SYMPTOMS',
    'HOW TO WEAR A NON-MEDICAL FABRIC MASK SAFELY',
    'HOW TO WEAR A MEDICAL MASK SAFELY'
  ];

  var img =
  [
    'assets/images/covidGL/covid1.jpg',
    'assets/images/covidGL/covid2.jpg',
    'assets/images/covidGL/covid3.jpeg',
    'assets/images/covidGL/covid4.png',
    'assets/images/covidGL/covid5.jpg',
    'assets/images/covidGL/covid6.png',
    'assets/images/covidGL/covid7.png',
    'assets/images/covidGL/covid8.png'

  ];
  var imgCard =
  [
    'assets/images/covidGL/covid1.jpg',
    'assets/images/covidGL/covid2.jpg',
    'assets/images/covidGL/covid3.jpeg',
    'assets/images/covidGL/covid4.png',
    'assets/images/covidGL/covid5.jpg',
    'assets/images/covidGL/covid6.png',
    'assets/images/covidGL/covid7.png',
    'assets/images/covidGL/covid8.png'

  ];


  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width * 0.6;
    return Scaffold(
      appBar: AppBar(
        title: Text('COVID GUIDELINES'),
        centerTitle: true,
        backgroundColor: kPrimaryColor,
      ),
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
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Container(
                          width: 100,
                          height: 100,
                          child: Image.asset(imgCard[index]),
                        ),
                      ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                type[index],
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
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