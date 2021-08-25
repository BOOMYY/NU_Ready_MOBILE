import 'package:flutter/material.dart';

class termsCondition extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(

      child: SingleChildScrollView(

          child: Column(
            children: [
              Text("Thank you for choosing to be part of our community at NU Ready (“Company”, “we”, “us”, “our”).We are committed to protecting your personal information and your right to privacy. \nIf you have any questions or concerns about this privacy notice, or our practices with regards to your personal information, please contact us at nuready.contactus@gmail.com. "),
              SizedBox(height: 20,),
              Text("When you visit our website http://www.nureadywebapp.com (the “Website”), use our mobile application, as the case may be (the “App”) and more generally, use any of our services (the “Services”, which include the Website and App), we appreciate that you are trusting us with your personal information. We take your privacy very seriously. In this privacy notice, we seek to explain to you in the clearest way possible what information we collect, how we use it and what rights you have in relation to it. We hope you take some time to read through it carefully, as it is important. If there are any terms in this privacy notice that you do not agree with, please discontinue use of our Services immediately. ")

            ],
          ),
        ),

    );
  }
}
