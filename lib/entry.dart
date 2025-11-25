import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/conditions.dart';
import 'package:my_first_app/main.dart';
import 'package:url_launcher/url_launcher.dart';

class Entry extends StatefulWidget {
  @override
  State<Entry> createState() => _EntryState();
}

class _EntryState extends State<Entry> {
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
              Spacer(),
              Text(
                'Entry',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacer(),
            ],
          ),
          backgroundColor: Colors.transparent,
          elevation: 0, // No shadow
        ),
      body: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Column(
          children: [
            Container(
              height: 30,
              width: double.infinity,
              color: Colors.grey.shade100,
              child: Padding(
                padding: const EdgeInsets.only(left: 20,top: 4.5),
                child: Text('Entry Condition',style: TextStyle(fontWeight: FontWeight.w600),),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: GestureDetector(
                onTap: (){
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Conditions()
                      ));
                },
                child: Row(
                  children: [
                    Container(
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(30)
                      ),
                      child: Icon(Icons.add,color: Colors.red,size: 18,),
                    ),
                    SizedBox(width: 5,),
                    Text('Add',style: TextStyle(color: Colors.red,fontWeight: FontWeight.w500),)
                  ],
                ),
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                height: 40,
                child: OutlinedButton(
                  onPressed: () {

                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Color(0xFF01BAAC),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    side: BorderSide.none,
                  ),
                  child: Text('Next',style: TextStyle(color: Colors.black),),
                ),
              ),
            ),


          ],
        ),
      )
    );


  }
}