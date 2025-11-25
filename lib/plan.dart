import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PlanPage extends StatefulWidget {
  @override
  State<PlanPage> createState() => _PlanPageState();
}





List<String> options = ['Option 1','Option 2','Option 3'];
class _PlanPageState extends State<PlanPage> {
  String currentOption = options[0];
  bool isExpanded = false;
  bool isStarted = false;
  bool isEnded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Image/climb.jpg'), // Replace 'background_image.jpg' with your image asset
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 25),
            child: Container(
              child: Column( // or any other container type as per your layout needs
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 50, left: 25),
                      child: Image.asset(
                        'assets/Image/back.png',
                        width: 30,
                        height: 30,
                      ),
                    ),
                  ),
                  SizedBox(height: 25,),
                  Padding(
                    padding: const EdgeInsets.only(left: 20,right: 20,top: 200),
                    child: Container(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Be the Bulls',style: TextStyle(color: Colors.white,fontSize: 20,fontFamily: 'Poppins',fontWeight: FontWeight.w600),),
                          Text('Upgrade Plans',style: TextStyle(color: Colors.white,fontSize: 28,fontFamily: 'Poppins',fontWeight: FontWeight.bold),),
                          SizedBox(height: 10,),
                          InkWell(
                            onTap: () {
                              setState(() {
                                currentOption = options[0].toString(); // Assuming options[0] is the value for this radio button
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: Color(0xff040404).withOpacity(0.72),
                                border: Border.all(color: Color(0xffD2AC47))
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ListTile(
                                    leading: Radio(
                                      groupValue: currentOption,
                                      onChanged: (value) {
                                        setState(() {
                                          currentOption = value.toString();
                                        });
                                      },
                                      value: options[0],
                                      activeColor: Color(0xffFFD700),
                                      fillColor: MaterialStateProperty.resolveWith<Color>(
                                            (Set<MaterialState> states) {
                                          if (states.contains(MaterialState.selected)) {
                                            return Color(0xffFFD700); // Color when radio button is selected
                                          }
                                          return Color(0xffFFD700); // Color when radio button is not selected
                                        },
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30,right: 30),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 28,
                                          width: 70,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(8),
                                            color: Colors.white
                                          ),
                                          child: Center(child: Text('ESSENTIAL',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xff272A30)),)),
                                        ),
                                        Spacer(),
                                        Text('\$ 200.00',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xffFFFFFF)),),
                                        Text('/ Mo',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xffBEB6B6)),),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 10,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30,right: 30),
                                    child: Text('Distraction-free trading and investing, with more charts, intervals and indicators',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,fontFamily: 'Poppins',color: Color(0xffF5F5F5).withOpacity(0.75)),),
                                  ),
                                  SizedBox(height: 10,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30,right: 30),
                                    child: Row(
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                setState(() {
                                                  isExpanded = !isExpanded;
                                                });
                                              },
                                              child: Row(
                                                children: [
                                                  Text('See benefits',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xffFFFFFF)),),
                                                  SizedBox(width: 5,),
                                                  Icon(Icons.arrow_drop_down, color: Colors.white), // Add spacing between icon and text
                                                ],
                                              ),
                                            ),
                                            if (isExpanded)
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('All limited links',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('Own analytics platform',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('Chat support',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('Optimize hashtags',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('Unlimited users',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 12,)
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                          InkWell(
                            onTap: () {
                              setState(() {
                                currentOption = options[1].toString(); // Assuming options[0] is the value for this radio button
                              });
                            },
                            child: Container(

                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: Color(0xff040404).withOpacity(0.72),
                                border: Border.all(color: Color(0xffFFD700))
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ListTile(
                                    leading: Radio(
                                      groupValue: currentOption,
                                      onChanged: (value) {
                                        setState(() {
                                          currentOption = value.toString();
                                        });
                                      },
                                      value: options[1],
                                      activeColor: Color(0xffC0C0C0),
                                      fillColor: MaterialStateProperty.resolveWith<Color>(
                                            (Set<MaterialState> states) {
                                          if (states.contains(MaterialState.selected)) {
                                            return Color(0xffFFD700); // Color when radio button is selected
                                          }
                                          return Color(0xffFFD700); // Color when radio button is not selected
                                        },
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30,right: 30),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 28,
                                          width: 70,
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(8),
                                              color: Colors.white
                                          ),
                                          child: Center(child: Text('ESSENTIAL',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xff272A30)),)),
                                        ),
                                        Spacer(),
                                        Text('\$ 200.00',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xffFFFFFF)),),
                                        Text('/ Mo',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xffBEB6B6)),),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 10,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30,right: 30),
                                    child: Text('Distraction-free trading and investing, with more charts, intervals and indicators',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,fontFamily: 'Poppins',color: Color(0xffF5F5F5).withOpacity(0.75)),),
                                  ),
                                  SizedBox(height: 10,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30,right: 30),
                                    child: Row(
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                setState(() {
                                                  isStarted = !isStarted;
                                                });
                                              },
                                              child: Row(
                                                children: [
                                                  Text('See benefits',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xffFFFFFF)),),
                                                  SizedBox(width: 5,),
                                                  Icon(Icons.arrow_drop_down, color: Colors.white), // Add spacing between icon and text
                                                ],
                                              ),
                                            ),
                                            if (isStarted)
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('All limited links',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('Own analytics platform',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('Chat support',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('Optimize hashtags',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('Unlimited users',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 12,)
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                          InkWell(
                            onTap: () {
                              setState(() {
                                currentOption = options[2].toString(); // Assuming options[0] is the value for this radio button
                              });
                            },
                            child: Container(

                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: Color(0xff040404).withOpacity(0.72),
                                border: Border.all(color: Color(0xffFFD700))
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ListTile(
                                    leading: Radio(
                                      groupValue: currentOption,
                                      onChanged: (value) {
                                        setState(() {
                                          currentOption = value.toString();
                                        });
                                      },
                                      value: options[2],
                                      activeColor: Color(0xffb08d57),
                                      fillColor: MaterialStateProperty.resolveWith<Color>(
                                            (Set<MaterialState> states) {
                                          if (states.contains(MaterialState.selected)) {
                                            return Color(0xffFFD700); // Color when radio button is selected
                                          }
                                          return Color(0xffFFD700); // Color when radio button is not selected
                                        },
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30,right: 30),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 28,
                                          width: 70,
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(8),
                                              color: Colors.white
                                          ),
                                          child: Center(child: Text('ESSENTIAL',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xff272A30)),)),
                                        ),
                                        Spacer(),
                                        Text('\$ 200.00',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xffFFFFFF)),),
                                        Text('/ Mo',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xffBEB6B6)),),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 10,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30,right: 30),
                                    child: Text('Distraction-free trading and investing, with more charts, intervals and indicators',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,fontFamily: 'Poppins',color: Color(0xffF5F5F5).withOpacity(0.75)),),
                                  ),
                                  SizedBox(height: 10,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30,right: 30),
                                    child: Row(
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                setState(() {
                                                  isEnded = !isEnded;
                                                });
                                              },
                                              child: Row(
                                                children: [
                                                  Text('See benefits',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xffFFFFFF)),),
                                                  SizedBox(width: 5,),
                                                  Icon(Icons.arrow_drop_down, color: Colors.white), // Add spacing between icon and text
                                                ],
                                              ),
                                            ),
                                            if (isEnded)
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('All limited links',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('Own analytics platform',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('Chat support',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('Optimize hashtags',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset('assets/Image/check.png',height: 15,width: 15,),
                                                      SizedBox(width: 15,),
                                                      Text('Unlimited users',style: TextStyle(color: Colors.white),),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 12,)
                                ],
                              ),
                            ),
                          ),

                        ],
                      )
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

    );
  }
}