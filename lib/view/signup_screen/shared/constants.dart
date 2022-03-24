import 'package:flutter/material.dart';

const textInputDecoration = InputDecoration(
  hintText: "",
  fillColor: Colors.white,
  filled: true,
  contentPadding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
  border: OutlineInputBorder(
    borderRadius: const BorderRadius.all(
      const Radius.circular(4.0),
    ),
  ),

);

const textStyle = TextStyle(
  fontFamily: 'Open Sans',
  color: Colors.black,
);

const textStyleTitle = TextStyle(
  fontFamily: 'Comfortaa',
  fontSize: 14,
);