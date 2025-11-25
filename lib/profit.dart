import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/main.dart';

class ProfitPage extends StatelessWidget {
  TextEditingController _controller = TextEditingController();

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
                'Profit and Loss',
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
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Container(

              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: Color(0xFFEBF8F7),
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20,right: 20,top: 35,bottom: 35),
                      child: Container(
                        width: double.infinity,
                        child: Column(
                          children: [
                            Text('Total account balance',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,fontFamily: 'Poppins',color: Color(0xFF818197)),),
                            Text('0.000000',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,fontFamily: 'Poppins',color: Color(0xFF082431)),),
                            SizedBox(height: 20,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    Text('Todays P&L',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,fontFamily: 'Poppins',color: Color(0xFF818197)),),
                                    Text('0.0000',style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold,fontFamily: 'Poppins',color: Color(0xFF082431)),),
                                    Text('+2.56',style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF0B958A)),)
                                  ],
                                ),
                                Column(
                                  children: [
                                    Text('30-Days P&L',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,fontFamily: 'Poppins',color: Color(0xFF818197)),),
                                    Text('7564.67',style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold,fontFamily: 'Poppins',color: Color(0xFF082431)),),
                                    Text('-345.76',style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF0B958A)),)
                                  ],
                                )
                              ],
                            )
                          ],

                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30,),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Icon(Icons.search,size: 25,),
                            SizedBox(width: 10,),
                            GestureDetector(
                                onTap: (){
                                  showModalBottomSheet(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return SizedBox(
                                          height: 300,
                                          child: Padding(
                                            padding: const EdgeInsets.all(15),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Text('Filter'),
                                                  ],
                                                ),
                                                Divider()
                                              ],
                                            ),
                                          )
                                        );
                                      },);
                                },
                                child: Image.asset('assets/Image/adjust.png',height: 20,width: 20,)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text('Download',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,fontFamily: 'Poppins',color: Color(0xFF818197)),),
                            SizedBox(width: 10,),
                            Image.asset('assets/Image/download.png',height: 20,width: 20,)
                          ],
                        ),
                      ),
                    ],
                  ),
          SizedBox(height: 15,),
          TextField(
            controller: _controller,
          decoration: InputDecoration(
            hintText: 'Search eg: BTCUSDT',
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Color(0xFFF5F5F5), // Set the background color
            contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
          ),
          onChanged: (value) {
            // Implement search functionality here
          },
          ),
             SizedBox(height: 25,),
             Column(
               children: [
                 Row(
                   children: [
                     Text('Qty:',style: TextStyle(fontFamily: 'Poppins',fontSize: 15,fontWeight: FontWeight.w400,color: Color(0xFF818197)),),
                     SizedBox(width: 5,),
                     Text('0.0678',style: TextStyle(fontFamily: 'Poppins',fontSize: 15,fontWeight: FontWeight.w600,color: Color(0xFF272A30)),)
                   ],
                 ),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text('BTCUSDT',style: TextStyle(fontFamily: 'Poppins',fontSize: 15,fontWeight: FontWeight.w400,color: Color(0xFF818197)),),
                     Text('-300.80',style: TextStyle(fontFamily: 'Poppins',fontSize: 15,fontWeight: FontWeight.w600,color: Color(0xFFD94671)),)
                   ],
                 ),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text('Datetime:',style: TextStyle(fontFamily: 'Poppins',fontSize: 15,fontWeight: FontWeight.w400,color: Color(0xFF818197)),),
                     Text('2023-12-01 01:36:40',style: TextStyle(fontFamily: 'Poppins',fontSize: 15,fontWeight: FontWeight.w600,color: Color(0xFF272A30)),)
                   ],
                 ),
                 SizedBox(height: 5,),
                 Divider(),
                 SizedBox(height: 5,),
                 Row(
                   children: [
                     Text('Qty:',style: TextStyle(fontFamily: 'Poppins',fontSize: 15,fontWeight: FontWeight.w400,color: Color(0xFF818197)),),
                     SizedBox(width: 5,),
                     Text('0.0678',style: TextStyle(fontFamily: 'Poppins',fontSize: 15,fontWeight: FontWeight.w600,color: Color(0xFF272A30)),)
                   ],
                 ),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text('BTCUSDT',style: TextStyle(fontFamily: 'Poppins',fontSize: 15,fontWeight: FontWeight.w400,color: Color(0xFF818197)),),
                     Text('-300.80',style: TextStyle(fontFamily: 'Poppins',fontSize: 15,fontWeight: FontWeight.w600,color: Color(0xFFD94671)),)
                   ],
                 ),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text('Datetime:',style: TextStyle(fontFamily: 'Poppins',fontSize: 15,fontWeight: FontWeight.w400,color: Color(0xFF818197)),),
                     Text('2023-12-01 01:36:40',style: TextStyle(fontFamily: 'Poppins',fontSize: 15,fontWeight: FontWeight.w600,color: Color(0xFF272A30)),)
                   ],
                 ),
                 SizedBox(height: 5,),
                 Divider()
               ],
             )

            ]
              ),
            ),
          ),
        )
    );
  }
}