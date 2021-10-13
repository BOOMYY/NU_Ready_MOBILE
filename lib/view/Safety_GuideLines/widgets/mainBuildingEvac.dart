import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';

class mainBuildingEvac extends StatefulWidget {
  @override
  _mainBuildingEvacState createState() => _mainBuildingEvacState();
}

class _mainBuildingEvacState extends State<mainBuildingEvac> {
  var type=[
    '1st Floor',
    '2nd Floor',
    '3rd Floor',
    '4th Floor',
    '5th Floor',
  ];
  var image=[
    'assets/images/Main Building/Main Building 1st.gif',
    'assets/images/Main Building/Main Building 2nd.gif',
    'assets/images/Main Building/Main Building 3rd.gif',
    'assets/images/Main Building/Main Building 4th.gif',
    'assets/images/Main Building/Main Building 5th.gif',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Main Building"),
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