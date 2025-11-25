import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AccountsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Color textColor = Color(0xFFEBF8F7);
    Color text1Color = Color(0xFF082431);
    Color text2Color = Color(0xFF0B958A);
    Color text3Color = Color(0xFFFCF9F9);
    Color text4Color = Color(0xFF676B6C);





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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20,right: 20,top: 0),
          child: Container(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Accounts Details',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Poppins'),),
                    Image.asset('assets/Image/women.png',height: 70,width: 70,)
                  ],
                ),
                SizedBox(height: 25,),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: textColor,
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Container(

                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Text('Plan Details',style: TextStyle(fontFamily:'Poppin',fontSize: 17,fontWeight: FontWeight.w600,),),
                              ),
                              Container(
                                child:OutlinedButton(onPressed: (){},
                                    style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.black,
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12), // Adjust the border radius as needed
                                      ),
                                    ),
                                    child: Text('Extend Plan',style: TextStyle(fontFamily:'Poppin',fontSize: 12,fontWeight: FontWeight.w500,),)
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  Container(
                                    child: Text('Membership',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 16,color: text1Color),),
                                  ),
                                  Container(
                                    child: Text('Edge',style:TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 14,color: text2Color),),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Container(
                                    child: Text('Plan Start',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 16,color: text1Color),),
                                  ),
                                  Container(
                                    child: Text('2024-02-02',style:TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 14,color: text2Color),),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Container(
                                    child: Text('Plan End',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 16,color: text1Color),),
                                  ),
                                  Container(
                                    child: Text('2025-02-02',style:TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 14,color: text2Color),),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 5,),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Benefits :',style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600,fontFamily: 'Poppins'),),
                              Text('1.Free paper trading till plan validity',style: TextStyle(color: text2Color),),
                              Text('2.Full access to strategy builder to create your own strategies.',style: TextStyle(color: text2Color),),
                              Text('3.Access to 10+ pre-build strategies.',style: TextStyle(color: text2Color),)
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                Container(
                  decoration: BoxDecoration(
                    color: text3Color,
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Container(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Text('Plan Details',style: TextStyle(fontFamily:'Poppin',fontSize: 17,fontWeight: FontWeight.w600,),),
                              ),
                              Container(
                                child:OutlinedButton(onPressed: (){},
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.black,
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12), // Adjust the border radius as needed
                                      ),
                                    ),
                                    child: Text('Extend Plan',style: TextStyle(fontFamily:'Poppin',fontSize: 12,fontWeight: FontWeight.w500,),)
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 7,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Full Name',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15),),
                              Text('DOB',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15),)
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Sanket Sawant',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w300,fontSize: 14,color: text4Color),),
                              Text('1995-07-28',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w300,fontSize: 14,color: text4Color),)
                            ],
                          ),
                          SizedBox(height: 7,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Email',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15),),
                              Row(
                                children: [
                                  Image.asset('assets/Image/verified.png',fit: BoxFit.contain,width: 40,height: 20,),
                                  Text('Phone',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15),)
                                ],
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('sanketb81@gmail.com',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w300,fontSize: 14,color: text4Color),),
                              Text('+917021725576',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w300,fontSize: 14,color: text4Color),)
                            ],
                          ),
                          SizedBox(height: 7,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text('Username',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15),)
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text('sanketb81',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w300,fontSize: 14,color: text4Color),)
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                Container(
                  decoration: BoxDecoration(
                    color: text3Color,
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
                              Text('Kotak Neo',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w300,fontSize: 14,color: text4Color),),
                              Text('ZP22098M',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w300,fontSize: 14,color: text4Color),)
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
        ),
      ),
    );
  }
}