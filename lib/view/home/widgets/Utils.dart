import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';


class Utils{
  static Future openLink({String url,})=> _launchUrl(url);

    static _launchUrl(String url)async{
      if(await canLaunch(url)){
        print('dito');
          await launch(url);
      }
    }
}