import 'package:flutter/material.dart';
import 'package:my_first_app/main.dart';

class FundPage extends StatelessWidget {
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
              'Fund View',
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
                        Text('Total Funds at broker end',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF082431)),),
                        SizedBox(height: 20,),
                        Text('Available Margin',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins',color: Color(0xFF082431)),),
                        Text('INR 0.00',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF0B958A)),),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Text('Opening Balance',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins',color: Color(0xFF082431)),),
                                Text('INR 0.00',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF0B958A)),)
                              ],
                            ),
                            Column(
                              children: [
                                Text('Margin Used',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins',color: Color(0xFF082431)),),
                                Text('INR 0.00',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF0B958A)),)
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
              Container(
                decoration: BoxDecoration(
                    color: Color(0xFFFCF9F9),
                    borderRadius: BorderRadius.circular(25)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Container(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text('Broker Details',style: TextStyle(fontFamily:'Poppin',fontSize: 17,fontWeight: FontWeight.w600,),)
                          ],
                        ),
                        SizedBox(height: 7,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Broker Name',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15),),
                            Text('Broker Name',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15),)
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Kotak Neo',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w300,fontSize: 14,color: Color(0xFF676B6C)),),
                            Text('ZP22098M',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w300,fontSize: 14,color: Color(0xFF676B6C)),)
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),

        ),
      )
    );
  }
}