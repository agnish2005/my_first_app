import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/exit2.dart';
import 'package:my_first_app/main.dart';
import 'package:url_launcher/url_launcher.dart';

class ExitPage extends StatefulWidget {
  @override
  State<ExitPage> createState() => _ExitPageState();
}

class _ExitPageState extends State<ExitPage> {
  bool isWordVisible = false;
  String? trippleChoose;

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
                'Exit',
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
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: (MediaQuery.sizeOf(context).width-50)*0.5,
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Stop Loss %',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 14,color: Color(0xFF010101)),)
                        ],
                      ),
                      SizedBox(height: 8,),
                      SizedBox(
                        height: 48,
                        width: 170,
                        child: Container(

                          child: TextField(
                            decoration: InputDecoration(
                              hintText: '0',
                              hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                              filled: true,
                              fillColor: Color(0xFFD2EEED).withOpacity(0.44),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none
                              ),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: Color(0xff017E7A))
                                // Set the border color when the field is focused
                              ),
                              contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  width: (MediaQuery.sizeOf(context).width-50)*0.5,
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Target Profit %',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 14,color: Color(0xFF010101)),)
                        ],
                      ),
                      SizedBox(height: 8,),
                      SizedBox(
                        height: 48,
                        width: 170,
                        child: Container(

                          child: TextField(
                            decoration: InputDecoration(
                              hintText: '0',
                              hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                              filled: true,
                              fillColor: Color(0xFFD2EEED).withOpacity(0.44),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none
                              ),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: Color(0xff017E7A))
                                // Set the border color when the field is focused
                              ),
                              contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 18,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Exit Conditions',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF010101)),)
              ],
            ),
            SizedBox(height: 10,),
            Center(
              child: SizedBox(
                height: 45,
                width: MediaQuery.of(context).size.width * 0.9, // Set the desired width
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Exit2()
                        ));
                  },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    side: BorderSide(
                      color: Color(0xFFD3D2D2), // Set the color of the border
                      width: 0.8, // Set the width of the border
                    ),
                  ),
                  child: Text(
                    '+  Add a Condition',
                    style: TextStyle(color: Color(0xFF010101), fontSize: 15),
                  ),
                ),
              ),
            ),
            SizedBox(height: 18,),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                onTap: () {
      setState(() {
      isWordVisible = !isWordVisible; // Toggle the visibility state
      });
      },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Show Option',style: TextStyle(color: Colors.blue,fontSize: 15,fontWeight: FontWeight.w500),),
            if (isWordVisible)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    Container(
                      width: (MediaQuery.sizeOf(context).width-50)*0.48,
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Trailing SL % (Optional)',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF010101).withOpacity(0.56)),)
                            ],
                          ),
                          SizedBox(height: 10,),
                          SizedBox(
                            height: 48,
                            width: 170,
                            child: Container(

                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: '0',
                                  hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                  filled: true,
                                  fillColor: Color(0xFFD2EEED).withOpacity(0.44),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide.none
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(color: Color(0xff017E7A))
                                    // Set the border color when the field is focused
                                  ),
                                  contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 20,),
                    Container(
                      width: (MediaQuery.sizeOf(context).width-50)*0.48,
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('TSPL Type',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF010101).withOpacity(0.56)),)
                            ],
                          ),
                          SizedBox(height: 10,),
                          Container(
                            height: 48,
                            width: MediaQuery.of(context).size.width * 0.43,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Color(0xffD2EEED).withOpacity(0.44)
                            ),
                            child: Column(
                              children: [
                                DropdownButtonHideUnderline( // Hide the default underline
                                  child: DropdownButton<String>( // Explicitly specify the type of DropdownButton
                                    hint: Text('Select Exchange',style: TextStyle(fontSize: 14),),
                                    value: trippleChoose,
                                    onChanged: (String? newValue) { // Ensure the type of newValue matches the type of valueChoose
                                      setState(() {
                                        trippleChoose = newValue; // Update the selected value
                                      });
                                    },
                                    items: [
                                      DropdownMenuItem(
                                        value: 'A',
                                        child: Text('A'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'B',
                                        child: Text('B'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'C',
                                        child: Text('C'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'D',
                                        child: Text('D'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'E',
                                        child: Text('E'),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              )

              ],
            )



                ) ],

        ),]
      ))
    );


  }
}