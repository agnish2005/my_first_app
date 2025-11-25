import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/main.dart';

class Copytrading extends StatefulWidget {
  @override
  State<Copytrading> createState() => _CopytradingState();
}

class _CopytradingState extends State<Copytrading> {
  @override
  Widget build(BuildContext context) {



    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Image.asset(
                  'assets/Image/back.png',
                  width: 30,
                  height: 30,
                ),
              ),
            ]
        ),),
      body: Text('')
    );
  }
}