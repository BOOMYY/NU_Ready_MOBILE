import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nu_ready/view/Safety_GuideLines/widgets/annexBuildingEvac.dart';
import 'package:nu_ready/view/Safety_GuideLines/widgets/jmbEvac.dart';
import 'package:nu_ready/view/Safety_GuideLines/widgets/mainBuildingEvac.dart';
import '../../../style_widgets/style.dart';

class evacutaion_plan extends StatelessWidget {

  var type=[
    'Main Building',
    'Annex',
    'JMB'
  ];
  var image=[
    'assets/images/evac.png',
    'assets/images/evac.png',
    'assets/images/evac.png'
  ];
  var pages=[
    ['Main Building',mainBuildingEvac()],
    ['Annex Building',annexBuildingEvac()],
    ['JMB Building',jmbEvac()]
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: ListView.builder(
          itemCount: null == type ? 0 : type.length,
          itemBuilder: (context, index) {
            return GestureDetector(
                onTap: () {
                  //showDialogFunc(context, image[index], type[index]);
                  Navigator.push(context,MaterialPageRoute(builder:(context)=>pages[index][1]));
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