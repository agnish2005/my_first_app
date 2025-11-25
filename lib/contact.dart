import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    double imageHeight = size.height * 0.3;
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
                'Contact Us',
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
      body:Container(
            width: size.width,
            height: size.height,
            decoration: BoxDecoration(
            gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFFFF).withOpacity(0.2),Color(0xFF147D7D).withOpacity(0.43)],
            ),
            ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Container(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Container(
                      child: Column(
                        children: [
                          Image.asset('assets/Image/contact2.png',width: 280,),
                          Text('We would like to hear from you',style: TextStyle(fontSize: 18,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xff082431)),),
                          Text('We are always there in service',style: TextStyle(fontSize: 15,fontFamily: 'Poppins',fontWeight: FontWeight.w300,color: Color(0xff3F3F40)),),
                          Text('for you!!',style: TextStyle(fontSize: 15,fontFamily: 'Poppins',fontWeight: FontWeight.w300,color: Color(0xff3F3F40)),),
                          SizedBox(height: 15,),
                          GestureDetector(
                            onTap: (){},
                            child: Container(
                              height: 90,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Color(0xffFFFFFF),
                                border: Border.all(
                                  color: Color(0xff606060), // Color for the border
                                  width: 0.2, // Adjust this value to control the thickness of the border
                                ),
                              ),
                              child: Row(
                            children: [
                            SizedBox(width: 10, height: 50), // Add SizedBox to enforce dimensions of the second container
                            Padding(
                              padding: const EdgeInsets.only(left: 14),
                              child: Container(
                                margin: EdgeInsets.only(left: 0),
                                width: 50, // Adjust the width of the small container as desired
                                height: 55, // Adjust the height of the small container as desired
                                decoration: BoxDecoration(
                                  color: Color(0xffFFFFFF), // Adjust the color of the small container as desired
                                  borderRadius: BorderRadius.circular(10), // Adjust the border radius as desired
                                ),
                                child: Center(
                                  child: SizedBox(
                                    width: 32, // Adjust the width of the image as desired
                                    height: 32, // Adjust the height of the image as desired
                                    child: Image.asset(
                                      'assets/Image/support.png', // Provide your image path here
                                      fit: BoxFit.cover, // Adjust the fit of the image as desired
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 21),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 62.5),
                                    child: Text(
                                      'Call', // Add your text here
                                      style: TextStyle(
                                          color: Color(0xff070707), // Adjust the text color as desired
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Poppins'
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'We are just one call away from you', // Add your text here
                                    style: TextStyle(
                                        color: Color(0xff606060), // Adjust the text color as desired
                                        fontSize: 13,
                                        fontWeight: FontWeight.w300,
                                        fontFamily: 'Poppins'
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: const EdgeInsets.only(top: 0,right: 20),
                              child: Text(
                                '>', // Add your text here
                                style: TextStyle(
                                    color: Colors.black, // Adjust the text color as desired
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Poppins'
                                ),
                              ),
                            ),
                                                    ],
                                                  ),
                            ),
                          ),
                          SizedBox(height: 20,),
                          GestureDetector(
                            onTap: (){},
                            child: Container(
                              height: 90,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Color(0xffFFFFFF),
                                border: Border.all(
                                  color: Color(0xff606060), // Color for the border
                                  width: 0.2, // Adjust this value to control the thickness of the border
                                ),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 10, height: 50), // Add SizedBox to enforce dimensions of the second container
                                  Padding(
                                    padding: const EdgeInsets.only(left: 14),
                                    child: Container(
                                      margin: EdgeInsets.only(left: 0),
                                      width: 50, // Adjust the width of the small container as desired
                                      height: 55, // Adjust the height of the small container as desired
                                      decoration: BoxDecoration(
                                        color: Color(0xffFFFFFF), // Adjust the color of the small container as desired
                                        borderRadius: BorderRadius.circular(10), // Adjust the border radius as desired
                                      ),
                                      child: Center(
                                        child: SizedBox(
                                          width: 32, // Adjust the width of the image as desired
                                          height: 32, // Adjust the height of the image as desired
                                          child: Image.asset(
                                            'assets/Image/chat1.png', // Provide your image path here
                                            fit: BoxFit.cover, // Adjust the fit of the image as desired
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 21),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(right: 62.5),
                                          child: Text(
                                            'Chat', // Add your text here
                                            style: TextStyle(
                                                color: Color(0xff070707), // Adjust the text color as desired
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600,
                                                fontFamily: 'Poppins'
                                            ),
                                          ),
                                        ),
                                        Text(
                                          'You can now connect through chat', // Add your text here
                                          style: TextStyle(
                                              color: Color(0xff606060), // Adjust the text color as desired
                                              fontSize: 13,
                                              fontWeight: FontWeight.w300,
                                              fontFamily: 'Poppins'
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Spacer(),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 0,right: 20),
                                    child: Text(
                                      '>', // Add your text here
                                      style: TextStyle(
                                          color: Colors.black, // Adjust the text color as desired
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Poppins'
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 20,),
                          GestureDetector(
                            onTap: (){},
                            child: Container(
                              height: 90,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Color(0xffFFFFFF),
                                border: Border.all(
                                  color: Color(0xff606060), // Color for the border
                                  width: 0.2, // Adjust this value to control the thickness of the border
                                ),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 10, height: 50), // Add SizedBox to enforce dimensions of the second container
                                  Padding(
                                    padding: const EdgeInsets.only(left: 14),
                                    child: Container(
                                      margin: EdgeInsets.only(left: 0),
                                      width: 50, // Adjust the width of the small container as desired
                                      height: 55, // Adjust the height of the small container as desired
                                      decoration: BoxDecoration(
                                        color: Color(0xffFFFFFF), // Adjust the color of the small container as desired
                                        borderRadius: BorderRadius.circular(10), // Adjust the border radius as desired
                                      ),
                                      child: Center(
                                        child: SizedBox(
                                          width: 32, // Adjust the width of the image as desired
                                          height: 32, // Adjust the height of the image as desired
                                          child: Image.asset(
                                            'assets/Image/email.png', // Provide your image path here
                                            fit: BoxFit.cover, // Adjust the fit of the image as desired
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 21),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(right: 62.5),
                                          child: Text(
                                            'Email Us', // Add your text here
                                            style: TextStyle(
                                                color: Color(0xff070707), // Adjust the text color as desired
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600,
                                                fontFamily: 'Poppins'
                                            ),
                                          ),
                                        ),
                                        Text(
                                          'Connect through email', // Add your text here
                                          style: TextStyle(
                                              color: Color(0xff606060), // Adjust the text color as desired
                                              fontSize: 13,
                                              fontWeight: FontWeight.w300,
                                              fontFamily: 'Poppins'
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Spacer(),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 0,right: 20),
                                    child: Text(
                                      '>', // Add your text here
                                      style: TextStyle(
                                          color: Colors.black, // Adjust the text color as desired
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Poppins'
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 20,),
                          Text('Follow Us On',style: TextStyle(fontWeight: FontWeight.w300,fontFamily: 'Poppins',fontSize: 15,color: Color(0xff082431)),),
                          SizedBox(height: 5,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap:(){},
                                  child: Image.asset('assets/Image/facebook.png',height: 32,width: 32,)),
                              GestureDetector(
                                  onTap:(){},
                                  child: SizedBox(width: 10,)),
                              GestureDetector(
                                  onTap:(){},
                                  child: Image.asset('assets/Image/instagram.png',height: 32,width: 32,)),
                              SizedBox(width: 10,),
                              Image.asset('assets/Image/x.png',height: 32,width: 32,)
                            ],
                          )
                        ],
                      )),
                ),

              ],
            ),
          ),
        ),
      ),
      )
    );
  }
}
