import 'package:flutter/material.dart';
import 'package:nu_ready/style_widgets/animation/colors.dart';

class addClass extends StatefulWidget {
  @override
  _addClassState createState() => _addClassState();
}

class _addClassState extends State<addClass> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Class'),
        backgroundColor: appBar,
      ),
    );
  }
}
