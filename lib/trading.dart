import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/main.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'dart:async';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';


class TradingPage extends StatefulWidget {
  @override
  State<TradingPage> createState() => _TradingPageState();
}

class _TradingPageState extends State<TradingPage> {
final myitems = [
  Image.asset('assets/Image/launch.png'),
  Image.asset('assets/Image/launch.png'),
  Image.asset('assets/Image/launch.png'),
  Image.asset('assets/Image/launch.png'),
  Image.asset('assets/Image/launch.png'),

];
int myCurrentIndex =  0;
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
                'assets/Image/menu.png',
                width: 24,
                height: 24,
              ),
            ),
            Spacer(),
            Text(
              'Trading Strategies',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            Icon(Icons.filter_alt_outlined)
          ],
        ),
      ),
      body:SingleChildScrollView(
        child: Column(
          children: [
            CarouselSlider(options: CarouselOptions(
              autoPlay: true,
              height: 175,
              autoPlayAnimationDuration: const Duration(seconds: 1),
              autoPlayInterval: const Duration(seconds: 2),
              enlargeCenterPage: true,
              aspectRatio: 5.0,
              onPageChanged: (index, reason){
                setState(() {
                  myCurrentIndex = index;
                });
              }
            ),
            items: myitems,),
            AnimatedSmoothIndicator(activeIndex: myCurrentIndex, count: myitems.length,effect: WormEffect(
              dotHeight: 8,
              dotWidth: 8,
              spacing: 5,
              dotColor: Colors.grey.shade200,
              activeDotColor: Colors.purple.shade900
            ),),
            Container(
              height: 200,

              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFFFFFFF),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: Colors.grey, // Set the border color
                      width: 0.5, // Set the border width
                    ),
                  ),
                  child: Column(
                    children: [
                      Expanded(

                          child: Container(

                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                    child: Container(

                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Image.asset('assets/Image/crypto.png'),
                                      ),
                                    )),
                                Expanded(
                                  flex: 4,
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 8,bottom: 8,left: 1),
                                      child: Container(

                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                Text('RSI Index',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 16,fontFamily: 'Poppins',color: Color(0xFF272A30)),),
                                                SizedBox(width: 10,),
                                                Text('created by',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 12,fontFamily: 'Poppins',color: Color(0xFF717171)),),
                                                SizedBox(width: 3,),
                                                Text('Sanket Sawant',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 13,fontFamily: 'Poppins',color: Color(0xFF151515)),)
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text('30.00%',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14,fontFamily: 'Poppins',color: Color(0xFF029489)),),
                                                SizedBox(width: 5,),
                                                Text('APR',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 11,fontFamily: 'Poppins',color: Color(0xFF029489)),)
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ))
                              ],
                            ),
                          )),
                      Expanded(

                          child: Container(

                            child: Row(
                              children: [
                                Expanded(
                                    flex: 1,
                                    child: Container(

                                    )),
                                Expanded(
                                    flex: 4,
                                    child: Container(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text('Perpetual',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 12,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                                            ],
                                          ),
                                          Wrap(
                                            runSpacing: 3,
                                            children: [
                                              SizedBox(
                                                height:15,
                                           width: MediaQuery.of(context).size.width * 0.2, // Set the desired width
                                                child: OutlinedButton(
                                                  onPressed: () {},
                                                  style: OutlinedButton.styleFrom(
                                                    backgroundColor: Color(0xFFF6F6F6),
                                                    side: BorderSide.none,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(10),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(0.1),
                                                    child: Text('Intraday',style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Colors.black),),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 3,),
                                              SizedBox(
                                                height:15,
                                                width: MediaQuery.of(context).size.width * 0.2, // Set the desired width
                                                child: OutlinedButton(
                                                  onPressed: () {},
                                                  style: OutlinedButton.styleFrom(
                                                    backgroundColor: Color(0xFFF6F6F6),
                                                    side: BorderSide.none,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(10),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(0.1),
                                                    child: Text('Intraday',style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Colors.black),),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 3,),
                                              SizedBox(
                                                height:15,
                                                width: MediaQuery.of(context).size.width * 0.2, // Set the desired width
                                                child: OutlinedButton(
                                                  onPressed: () {},
                                                  style: OutlinedButton.styleFrom(
                                                    backgroundColor: Color(0xFFF6F6F6),
                                                    side: BorderSide.none,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(10),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(0.1),
                                                    child: Text('Intraday',style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Colors.black),),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(
                                                height:15,
                                                width: MediaQuery.of(context).size.width * 0.2, // Set the desired width
                                                child: OutlinedButton(
                                                  onPressed: () {},
                                                  style: OutlinedButton.styleFrom(
                                                    backgroundColor: Color(0xFFF6F6F6),
                                                    side: BorderSide.none,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(10),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(0.1),
                                                    child: Text('Intraday',style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Colors.black),),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ))
                              ],
                            ),
                          )),
                      Container(
                        height: 35,
                        width: double.infinity,
                        child: OutlinedButton(onPressed: (){},

                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25),bottomRight: Radius.circular(25),topRight: Radius.zero,topLeft: Radius.zero),
                            ),
                            backgroundColor: Color(0xFFF1F1F1),
                            side: BorderSide(color: Colors.transparent),
                          ),

                          child: Text('Deploy',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w600,fontSize: 15,color: Color(0xFF000000)),),),
                      )
                    ],
                  )

                ),
              ),
            ),
            Container(
              height: 200,

              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: Colors.grey, // Set the border color
                        width: 0.5, // Set the border width
                      ),
                    ),
                    child: Column(
                      children: [
                        Expanded(

                            child: Container(

                              child: Row(
                                children: [
                                  Expanded(
                                      flex: 1,
                                      child: Container(

                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Image.asset('assets/Image/crypto.png'),
                                        ),
                                      )),
                                  Expanded(
                                      flex: 4,
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 8,bottom: 8,left: 1),
                                        child: Container(

                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  Text('RSI Index',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 16,fontFamily: 'Poppins',color: Color(0xFF272A30)),),
                                                  SizedBox(width: 10,),
                                                  Text('created by',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 12,fontFamily: 'Poppins',color: Color(0xFF717171)),),
                                                  SizedBox(width: 3,),
                                                  Text('Sanket Sawant',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 13,fontFamily: 'Poppins',color: Color(0xFF151515)),)
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Text('30.00%',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14,fontFamily: 'Poppins',color: Color(0xFF029489)),),
                                                  SizedBox(width: 5,),
                                                  Text('APR',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 11,fontFamily: 'Poppins',color: Color(0xFF029489)),)
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ))
                                ],
                              ),
                            )),
                        Expanded(

                            child: Container(

                              child: Row(
                                children: [
                                  Expanded(
                                      flex: 1,
                                      child: Container(

                                      )),
                                  Expanded(
                                      flex: 4,
                                      child: Container(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Text('Perpetual',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 12,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                                              ],
                                            ),
                                            Wrap(
                                              runSpacing: 3,
                                              children: [
                                                SizedBox(
                                                  height:15,
                                                  width: MediaQuery.of(context).size.width * 0.2, // Set the desired width
                                                  child: OutlinedButton(
                                                    onPressed: () {},
                                                    style: OutlinedButton.styleFrom(
                                                      backgroundColor: Color(0xFFF6F6F6),
                                                      side: BorderSide.none,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(10),
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.all(0.1),
                                                      child: Text('Intraday',style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Colors.black),),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 3,),
                                                SizedBox(
                                                  height:15,
                                                  width: MediaQuery.of(context).size.width * 0.2, // Set the desired width
                                                  child: OutlinedButton(
                                                    onPressed: () {},
                                                    style: OutlinedButton.styleFrom(
                                                      backgroundColor: Color(0xFFF6F6F6),
                                                      side: BorderSide.none,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(10),
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.all(0.1),
                                                      child: Text('Intraday',style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Colors.black),),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 3,),
                                                SizedBox(
                                                  height:15,
                                                  width: MediaQuery.of(context).size.width * 0.2, // Set the desired width
                                                  child: OutlinedButton(
                                                    onPressed: () {},
                                                    style: OutlinedButton.styleFrom(
                                                      backgroundColor: Color(0xFFF6F6F6),
                                                      side: BorderSide.none,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(10),
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.all(0.1),
                                                      child: Text('Intraday',style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Colors.black),),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height:15,
                                                  width: MediaQuery.of(context).size.width * 0.2, // Set the desired width
                                                  child: OutlinedButton(
                                                    onPressed: () {},
                                                    style: OutlinedButton.styleFrom(
                                                      backgroundColor: Color(0xFFF6F6F6),
                                                      side: BorderSide.none,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(10),
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.all(0.1),
                                                      child: Text('Intraday',style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Colors.black),),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ))
                                ],
                              ),
                            )),
                        Container(
                          height: 35,
                          width: double.infinity,
                          child: OutlinedButton(onPressed: (){},

                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25),bottomRight: Radius.circular(25),topRight: Radius.zero,topLeft: Radius.zero),
                              ),
                              backgroundColor: Color(0xFFF1F1F1),
                              side: BorderSide(color: Colors.transparent),
                            ),

                            child: Text('Deploy',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w600,fontSize: 15,color: Color(0xFF000000)),),),
                        )
                      ],
                    )

                ),
              ),
            ),
            Container(
              height: 200,

              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: Colors.grey, // Set the border color
                        width: 0.5, // Set the border width
                      ),
                    ),
                    child: Column(
                      children: [
                        Expanded(

                            child: Container(

                              child: Row(
                                children: [
                                  Expanded(
                                      flex: 1,
                                      child: Container(

                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Image.asset('assets/Image/crypto.png'),
                                        ),
                                      )),
                                  Expanded(
                                      flex: 4,
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 8,bottom: 8,left: 1),
                                        child: Container(

                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  Text('RSI Index',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 16,fontFamily: 'Poppins',color: Color(0xFF272A30)),),
                                                  SizedBox(width: 10,),
                                                  Text('created by',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 12,fontFamily: 'Poppins',color: Color(0xFF717171)),),
                                                  SizedBox(width: 3,),
                                                  Text('Sanket Sawant',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 13,fontFamily: 'Poppins',color: Color(0xFF151515)),)
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Text('30.00%',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14,fontFamily: 'Poppins',color: Color(0xFF029489)),),
                                                  SizedBox(width: 5,),
                                                  Text('APR',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 11,fontFamily: 'Poppins',color: Color(0xFF029489)),)
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ))
                                ],
                              ),
                            )),
                        Expanded(

                            child: Container(

                              child: Row(
                                children: [
                                  Expanded(
                                      flex: 1,
                                      child: Container(

                                      )),
                                  Expanded(
                                      flex: 4,
                                      child: Container(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Text('Perpetual',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 12,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                                              ],
                                            ),
                                            Wrap(
                                              runSpacing: 3,
                                              children: [
                                                SizedBox(
                                                  height:15,
                                                  width: MediaQuery.of(context).size.width * 0.2, // Set the desired width
                                                  child: OutlinedButton(
                                                    onPressed: () {},
                                                    style: OutlinedButton.styleFrom(
                                                      backgroundColor: Color(0xFFF6F6F6),
                                                      side: BorderSide.none,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(10),
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.all(0.1),
                                                      child: Text('Intraday',style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Colors.black),),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 3,),
                                                SizedBox(
                                                  height:15,
                                                  width: MediaQuery.of(context).size.width * 0.2, // Set the desired width
                                                  child: OutlinedButton(
                                                    onPressed: () {},
                                                    style: OutlinedButton.styleFrom(
                                                      backgroundColor: Color(0xFFF6F6F6),
                                                      side: BorderSide.none,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(10),
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.all(0.1),
                                                      child: Text('Intraday',style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Colors.black),),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 3,),
                                                SizedBox(
                                                  height:15,
                                                  width: MediaQuery.of(context).size.width * 0.2, // Set the desired width
                                                  child: OutlinedButton(
                                                    onPressed: () {},
                                                    style: OutlinedButton.styleFrom(
                                                      backgroundColor: Color(0xFFF6F6F6),
                                                      side: BorderSide.none,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(10),
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.all(0.1),
                                                      child: Text('Intraday',style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Colors.black),),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height:15,
                                                  width: MediaQuery.of(context).size.width * 0.2, // Set the desired width
                                                  child: OutlinedButton(
                                                    onPressed: () {},
                                                    style: OutlinedButton.styleFrom(
                                                      backgroundColor: Color(0xFFF6F6F6),
                                                      side: BorderSide.none,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(10),
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.all(0.1),
                                                      child: Text('Intraday',style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Colors.black),),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ))
                                ],
                              ),
                            )),
                        Container(
                          height: 35,
                          width: double.infinity,
                          child: OutlinedButton(onPressed: (){},

                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25),bottomRight: Radius.circular(25),topRight: Radius.zero,topLeft: Radius.zero),
                              ),
                              backgroundColor: Color(0xFFF1F1F1),
                              side: BorderSide(color: Colors.transparent),
                            ),

                            child: Text('Deploy',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w600,fontSize: 15,color: Color(0xFF000000)),),),
                        )
                      ],
                    )

                ),
              ),
            ),

          ],
        ),
      )
    );
  }
}
