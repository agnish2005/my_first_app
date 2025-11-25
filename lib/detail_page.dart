import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Detailpage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail'),
      ),
      body: Center(
        child: Container(
          child: Hero(
             tag: 'background',
             child: Image.asset('assets/Image/prasaninfotech_logo.jpg'),
          ),
        ),
      ),
    );
  }
}