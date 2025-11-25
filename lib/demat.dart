import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/main.dart';

class DematPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Image.asset(
              'assets/Image/back.png',
              width: 30,
              height: 30,
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0, // No shadow
        ),
      body:SingleChildScrollView(
        child: Container(
          
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              width: double.infinity,
              color: Colors.white,
              child:  LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Open your Demat Account',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w600,fontSize: 18),),
                      SizedBox(height: 10,),
                      Text('We are trusted by india’s top brokers!',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,fontFamily: 'Poppins',color: Color(0xFF55595B)),),
                      Text('Choose your broker to open demat account',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,fontFamily: 'Poppins',color: Color(0xFF55595B)),),
                    SizedBox(height: 20,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: constraints.maxWidth * 0.49,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: Colors.black,width: 0.3)
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left:30,right:30,top:15,bottom: 15),
                                  child: Container(
                                    child: Image.asset('assets/Image/alice.png',height: 70,),
                                  ),
                                ),
                                SizedBox(height: 2,),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Free Demat account opening')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Lifetime free quity deliveries')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Low Brokerage')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Free API Access')),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 15,),
                                Container(
                                  height: 40,
                                  width: double.infinity,
                                  child: OutlinedButton(onPressed: (){},
        
                                    style: OutlinedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25),bottomRight: Radius.circular(25),topRight: Radius.zero,topLeft: Radius.zero),
                                      ),
                                      backgroundColor: Color(0xFF01BAAC),
                                      side: BorderSide(color: Colors.transparent),
                                    ),
        
                                    child: Text('Open Account',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 14,color: Colors.white),),),
                                )
                              ],
                            ),
                          ),
                          Container(
                            width: constraints.maxWidth * 0.49,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: Colors.black,width: 0.3)
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left:30,right:30,top:15,bottom: 15),
                                  child: Container(
                                    child: Image.asset('assets/Image/angel.png',height: 70,),
                                  ),
                                ),
                                SizedBox(height: 2,),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Free Demat account opening')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Lifetime free quity deliveries')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Low Brokerage')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Free API Access')),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 15,),
                                Container(
                                  height: 40,
                                  width: double.infinity,
                                  child: OutlinedButton(onPressed: (){},
        
                                    style: OutlinedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25),bottomRight: Radius.circular(25),topRight: Radius.zero,topLeft: Radius.zero),
                                      ),
                                      backgroundColor: Color(0xFF01BAAC),
                                      side: BorderSide(color: Colors.transparent),
                                    ),
        
                                    child: Text('Open Account',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 14,color: Colors.white),),),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 25,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: constraints.maxWidth * 0.49,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: Colors.black,width: 0.3)
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left:30,right:30,top:15,bottom: 15),
                                  child: Container(
                                    child: Image.asset('assets/Image/swastika.png',height: 70,),
                                  ),
                                ),
                                SizedBox(height: 2,),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Free Demat account opening')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Lifetime free quity deliveries')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Low Brokerage')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Free API Access')),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 15,),
                                Container(
                                  height: 40,
                                  width: double.infinity,
                                  child: OutlinedButton(onPressed: (){},
        
                                    style: OutlinedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25),bottomRight: Radius.circular(25),topRight: Radius.zero,topLeft: Radius.zero),
                                      ),
                                      backgroundColor: Color(0xFF01BAAC),
                                      side: BorderSide(color: Colors.transparent),
                                    ),
        
                                    child: Text('Open Account',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 14,color: Colors.white),),),
                                )
                              ],
                            ),
                          ),
                          Container(
                            width: constraints.maxWidth * 0.49,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: Colors.black,width: 0.3)
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left:30,right:30,top:15,bottom: 15),
                                  child: Container(
                                    child: Image.asset('assets/Image/zebu.png',height: 70,),
                                  ),
                                ),
                                SizedBox(height: 2,),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Free Demat account opening')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Lifetime free quity deliveries')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Low Brokerage')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Free API Access')),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 15,),
                                Container(
                                  height: 40,
                                  width: double.infinity,
                                  child: OutlinedButton(onPressed: (){},
        
                                    style: OutlinedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25),bottomRight: Radius.circular(25),topRight: Radius.zero,topLeft: Radius.zero),
                                      ),
                                      backgroundColor: Color(0xFF01BAAC),
                                      side: BorderSide(color: Colors.transparent),
                                    ),
        
                                    child: Text('Open Account',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 14,color: Colors.white),),),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 25,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: constraints.maxWidth * 0.49,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: Colors.black,width: 0.3)
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left:30,right:30,top:15,bottom: 15),
                                  child: Container(
                                    child: Image.asset('assets/Image/zerodha.png',height: 70,),
                                  ),
                                ),
                                SizedBox(height: 2,),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Free Demat account opening')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Lifetime free quity deliveries')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Low Brokerage')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Free API Access')),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 15,),
                                Container(
                                  height: 40,
                                  width: double.infinity,
                                  child: OutlinedButton(onPressed: (){},
        
                                    style: OutlinedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25),bottomRight: Radius.circular(25),topRight: Radius.zero,topLeft: Radius.zero),
                                      ),
                                      backgroundColor: Color(0xFF01BAAC),
                                      side: BorderSide(color: Colors.transparent),
                                    ),
        
                                    child: Text('Open Account',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 14,color: Colors.white),),),
                                )
                              ],
                            ),
                          ),
                          Container(
                            width: constraints.maxWidth * 0.49,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: Colors.black,width: 0.3)
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left:30,right:30,top:15,bottom: 15),
                                  child: Container(
                                    child: Image.asset('assets/Image/fyers.png',height: 70,),
                                  ),
                                ),
                                SizedBox(height: 2,),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Free Demat account opening')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Lifetime free quity deliveries')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Low Brokerage')),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:10,right:10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/Image/ok.png',height: 20,width: 20,),
                                      Flexible(child: Text('Free API Access')),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 15,),
                                Container(
                                  height: 40,
                                  width: double.infinity,
                                  child: OutlinedButton(onPressed: (){},
        
                                    style: OutlinedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25),bottomRight: Radius.circular(25),topRight: Radius.zero,topLeft: Radius.zero),
                                      ),
                                      backgroundColor: Color(0xFF01BAAC),
                                      side: BorderSide(color: Colors.transparent),
                                    ),
        
                                    child: Text('Open Account',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 14,color: Colors.white),),),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ],
                  );
                }
              ),
            ),
          ),
        ),
      )
    );
  }
}