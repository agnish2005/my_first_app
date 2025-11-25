import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_first_app/login.dart';

class OpenScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    double imageHeight = size.height * 0.3;
    return Scaffold(

      body:Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFFFF).withOpacity(1),Color(0xFFECFFFF).withOpacity(1),Color(0xFFE1FFFF).withOpacity(1),Color(0xFFDBF9F8).withOpacity(1)],
          ),
        ),
        child: Container(
          height: size.height,
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: <Widget>[
              Positioned(
                  top: (size.height - imageHeight) / 2,
                  right: 0,
                  child: Image.asset(
                    'assets/Image/blue.png',width: size.width*0.6,
                  )),
              Positioned(
                  top: (size.height - imageHeight) / 1.15,
                  left: 0,
                  child: Image.asset(
                    'assets/Image/yellow.png',width: size.width*0.4,
                  )),
              Positioned(
                  bottom: 0,
                  left: 0,
                  child: Image.asset(
                    'assets/Image/women (2).png',width: size.width*0.88,
                  )),
              Padding(
                padding: const EdgeInsets.only(top: 85,left: 28,right: 15),
                child: Positioned(
                  top: size.height * 0.1, // Adjust this value for vertical positioning
                  left: size.width * 0.1, // Adjust this value for horizontal positioning
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Let’s Get Started',
                        style: TextStyle(fontSize: 45,fontFamily: 'Poppins',fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5,),
                      Row(
                        children: [
                          Image.asset('assets/Image/moon.png',height: 70,width: 70,),
                          SizedBox(width: 10,),
                          Text(
                            'Algo Trading',
                            style: TextStyle(fontSize: 45,fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Text('With Us ..',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 45),),
                      Text('Connect with us for live trading on crypto and copy trade function.',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500),),
                      SizedBox(height: 10,),
                      Padding(
                        padding: const EdgeInsets.only(right: 30),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            GestureDetector(
                                onTap:(){
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => LoginPage()
                                      ));
                                },
                                child: Image.asset('assets/Image/arrow.png',height: 70,width: 70,))
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),

        ),
      ),
    );
  }
}