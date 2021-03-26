import 'package:flutter/material.dart';

class loginPage extends StatefulWidget {
  @override
  _loginPageState createState() => _loginPageState();
}

class _loginPageState extends State<loginPage> {
  FocusNode myFocusNode = new FocusNode();
  TextEditingController _passwordController = new TextEditingController();

  bool _obscureText = true;

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }



  @override
  Widget build(BuildContext context) {
    double height_var = MediaQuery.of(context).size.height;
    double width_var = MediaQuery.of(context).size.width;
    return Container(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            elevation: 0,
            brightness: Brightness.light,
            backgroundColor: Colors.white,
//    TODO:  pwede pa maglagay ng any button or any design if kailangan hehehez
          ),
          body: SingleChildScrollView(
            child: Container(
              height: height_var,
              width:double.infinity,
              margin: EdgeInsets.only(left: 10, right: 10),
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: <Widget>[
                  Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
//        TODO: LOGO NG APP NATEN DITO SIYA SA CONTAINER
                          Container(
                            height: MediaQuery.of(context).size.height / 5,
                            child: Center(
                              child: Container(
//                                TODO: EXAMPLE LANG YUNG LOGO DITO GALING SA NETWORK
                                child: Image.network("https://thumbs.dreamstime.com/b/lamp-ambulance-emergency-logo-designs-inspiration-isolated-white-background-130414393.jpg"),
                                height: 500,
                                width: 500,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: height_var/30,
                          ),
                          Container(
                            child: Text('NU-Ready',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                            )
                          ),
                          Center(
                            child: Form(
                              child: SingleChildScrollView(
                                child: Column(
                                  children: <Widget>[
                                    SizedBox(
                                      height: height_var/30,
                                    ),
                                    Container(
                                      width: width_var/1.2,
                                      child: TextFormField(
                                        decoration: InputDecoration(
                                          labelText: 'Email',
                                          filled: true,
                                          prefixIcon: new Icon(Icons.person,color: Colors.black,),
                                          labelStyle: TextStyle(
                                              color: myFocusNode.hasFocus
                                                  ? Colors.blue
                                                  : Colors.black),
                                          contentPadding: EdgeInsets.symmetric(
                                              vertical: 0, horizontal: 10),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                  color: Colors.grey[400])),
                                          border: OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                  color: Colors.grey[400])),
                                        ),
                                        keyboardType: TextInputType.emailAddress,
                                        onChanged: (val) {
                                          setState(() {
                                          });
                                        },
                                        validator: (value) {
                                          if (value.isEmpty) {
                                            return 'Incorrect Email';
                                          }
                                          return null;
                                          }
                                      ),
                                    ),
                                  SizedBox(
                                  height: width_var/15,
                                ),
                                    Container(
                                      width: width_var/1.2,
                                      child: TextFormField(
                                        decoration: InputDecoration(
                                            labelText: 'Password',
                                            filled: true,
                                            prefixIcon: new Icon(Icons.lock, color: Colors.black,),
                                            labelStyle: TextStyle(
                                                color: myFocusNode.hasFocus
                                                    ? Colors.blue
                                                    : Colors.black),
                                            contentPadding: EdgeInsets.symmetric(
                                                vertical: 0, horizontal: 10),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                BorderRadius.circular(10),
                                                borderSide: BorderSide(
                                                    color: Colors.grey[400])),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                BorderRadius.circular(10),
                                                borderSide: BorderSide(
                                                    color: Colors.grey[400])),
//                                            suffixIcon: InkWell(
//                                              onTap: _toggle,
//                                              child: Icon(
//                                                _obscureText ?
//                                                Icons.visibility : Icons
//                                                    .visibility_off, color: Colors.black54,
//                                              ),
//                                            )
                                        ),
                                        obscureText: _obscureText,
                                        controller: _passwordController,
                                        onChanged: (val) {
                                          setState(() {
//                                            data.password = val;
                                          });
                                        },
                                        validator: (value) {
                                          if (value.isEmpty) {
                                            return 'Incorrect Password';
                                          }
                                          return null;
                                        },
                                      ),
                                    ),
                                    SizedBox(
                                      height: height_var/30,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 10),
                                      child: Container(
                                        padding: EdgeInsets.only(top: 3, left: 3),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: MaterialButton(
                                          minWidth: width_var/1.2,
                                          height: height_var/13,
                                          onPressed: (){
//                TODO: Dito lalagay yung code hahaha
                                          },
                                          color: Colors.blue,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(10)
                                          ),
                                          child: Text(
                                            'Login',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 18,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: <Widget>[
                                          Text(
                                            "Don't have an account?",
                                        style: TextStyle(
                                          color: Color(0xFF8A8A8A),
                                          fontSize: 14,
                                        ),
                                          ),
                                      InkWell(
                                        onTap: () {
//                                    TODO: CODE ULET
                                        },
                                        child: Text(" Sign up here.",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF2353FF),
                                              fontSize: 14,
                                            )),
                                      ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
