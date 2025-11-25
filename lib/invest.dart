import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gradient_slide_to_act/gradient_slide_to_act.dart';
import 'package:my_first_app/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:my_first_app/contact.dart';
import 'package:swipeable_button_view/swipeable_button_view.dart';
import 'package:page_transition/page_transition.dart';
import 'package:lite_rolling_switch/lite_rolling_switch.dart';
import 'package:flutter_switch/flutter_switch.dart';


class InvestPage extends StatefulWidget {

  @override
  State<InvestPage> createState() => _InvestPageState();
}
class _InvestPageState extends State<InvestPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  TextEditingController _controller = TextEditingController();
  bool isPaperPressed = false;
  bool isLivePressed = false;
  bool isButtonPressed = false;
  bool isClickedPressed = false;
  bool isBellPressed = false;
  bool isTilePressed = false;
  bool switchValue = false;
  bool isFinished = false;
  bool _lights = false;


  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 15,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => MyHomePage(title: 'Flutter container')
                      )
                  );
                },
                child: Image.asset(
                  'assets/Image/cancell.png',
                  width: 35,
                  height: 35,
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ITC',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        'NSE 442.90',
                        style: TextStyle(
                          color: Color(0xFF818197),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Image.asset('assets/Image/sendletter.png',height: 15,width: 15,),
                      Text(
                        'NSE 442.90',
                        style: TextStyle(
                          color: Color(0xFF1AA528),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Spacer(),
              GestureDetector(

                onTap: () {
                  setState(() {
                    _lights = !_lights;
                  });
                },
                child: Container(
                  width: 70,
                  height: 32,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.0),
                    color: _lights ? Color(0xff4FBF4D).withOpacity(0.63) : Colors.red.withOpacity(0.63),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _lights ? Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: Text(
                          'Buy',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ) : SizedBox(),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _lights ? Color(0xff229D36) : Colors.red,
                        ),
                      ),
                      !_lights ? Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: Text(
                          'Sell',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ) : SizedBox(),
                    ],
                  ),
                ),
              )


            ],
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          bottom: TabBar(
            controller: _tabController,
            labelStyle: TextStyle(
              fontSize: 15, // Adjust font size as needed
              fontWeight: FontWeight.bold, // Adjust font weight as needed
              color: Color(0xFF0BB0AB), // Adjust text color as needed
            ),
            tabs: [
              Tab(text: 'Investment'),
              Tab(text: 'Intraday'),
            ],
            indicator: BoxDecoration(
              border: Border(
                bottom: BorderSide(width: 3,color: Color(0xFF0BB0AB)), // Adjust thickness and color as needed
              ),
            ),
          ),
        ),



        body: TabBarView(
            controller: _tabController,
          children:[
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: (MediaQuery.sizeOf(context).width-50)*0.48,
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Quantity',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                ],
                              ),
                              SizedBox(height: 10,),
                              TextField(
                                decoration: InputDecoration(
                                  hintText: '1',
                                  hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                  filled: true,
                                  fillColor: Color(0xFFFFFFFF),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: BorderSide(color: Color(0xFFDDDDDD))
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),

                                     // Set the border color when the field is focused
                                  ),
                                  contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          width: (MediaQuery.sizeOf(context).width-50)*0.48,
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Buying Price',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                ],
                              ),
                              SizedBox(height: 10,),
                              TextField(
                                decoration: InputDecoration(
                                  hintText: '1',
                                  hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                  filled: true,
                                  fillColor: Color(0xFFFFFFFF),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: BorderSide(color: Color(0xFFDDDDDD))
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),

                                    // Set the border color when the field is focused
                                  ),
                                  contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 12,),
                    Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Order Type',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                      ],
                    ),
                    SizedBox(height: 10,),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Wrap(
                        runSpacing: 6,
                        children: [
                          SizedBox(
                            height:45,
                            width: MediaQuery.of(context).size.width * 0.28, // Set the desired width
                            child: OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  isPaperPressed = true;
                                  isLivePressed = false;
                                  isButtonPressed = false;
                                  isClickedPressed = false;
                                });
                              },
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                      (Set<MaterialState> states) {
                                    // Check if the button is pressed
                                    if (isPaperPressed) {
                                      return Color(0xFF01BAAC); // Set the background color to black if pressed
                                    } else {
                                      return Color(0xFFEBF8F7); // Set the default background color
                                    }
                                  },
                                ),
                                side: MaterialStateProperty.all(BorderSide.none), // Remove the border
                                shape: MaterialStateProperty.all(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: Text('LIMIT',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: Colors.black),),
                              ),
                            ),
                          ),
                          SizedBox(width: 6,),
                          SizedBox(
                            height:45,
                            width: MediaQuery.of(context).size.width * 0.28, // Set the desired width
                            child: OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  isPaperPressed = false;
                                  isLivePressed = true;
                                  isButtonPressed = false;
                                  isClickedPressed = false;
                                });
                              },
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                      (Set<MaterialState> states) {
                                    // Check if the button is pressed
                                    if (isLivePressed) {
                                      return Color(0xFF01BAAC); // Set the background color to black if pressed
                                    } else {
                                      return Color(0xFFEBF8F7); // Set the default background color
                                    }
                                  },
                                ),
                                side: MaterialStateProperty.all(BorderSide.none), // Remove the border
                                shape: MaterialStateProperty.all(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: Text('MARKET',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: Colors.black),),
                              ),
                            ),
                          ),
                          SizedBox(width: 6,),
                          SizedBox(
                            height:45,
                            width: MediaQuery.of(context).size.width * 0.28, // Set the desired width
                            child: OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  isPaperPressed = false;
                                  isLivePressed = false;
                                  isButtonPressed = true;
                                  isClickedPressed = false;
                                });
                              },
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                      (Set<MaterialState> states) {
                                    // Check if the button is pressed
                                    if (isButtonPressed) {
                                      return Color(0xFF01BAAC); // Set the background color to black if pressed
                                    } else {
                                      return Color(0xFFEBF8F7); // Set the default background color
                                    }
                                  },
                                ),
                                side: MaterialStateProperty.all(BorderSide.none), // Remove the border
                                shape: MaterialStateProperty.all(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: Text('SL-LIMIT',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: Colors.black),),
                              ),
                            ),
                          ),
                          SizedBox(
                            height:45,
                            width: MediaQuery.of(context).size.width * 0.28, // Set the desired width
                            child: OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  isPaperPressed = false;
                                  isLivePressed = false;
                                  isButtonPressed = false;
                                  isClickedPressed = true;
                                });
                              },
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                      (Set<MaterialState> states) {
                                    // Check if the button is pressed
                                    if (isClickedPressed) {
                                      return Color(0xFF01BAAC); // Set the background color to black if pressed
                                    } else {
                                      return Color(0xFFEBF8F7); // Set the default background color
                                    }
                                  },
                                ),
                                side: MaterialStateProperty.all(BorderSide.none), // Remove the border
                                shape: MaterialStateProperty.all(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: Text('SL-MKT',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: Colors.black),),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10,),
                    Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Order Type',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                      ],
                    ),
                    SizedBox(height: 10,),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Wrap(
                        runSpacing: 6,
                        children: [
                          SizedBox(
                            height:45,
                            width: MediaQuery.of(context).size.width * 0.28, // Set the desired width
                            child: OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  isBellPressed = true;
                                  isTilePressed = false;
                                });
                              },
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                      (Set<MaterialState> states) {
                                    // Check if the button is pressed
                                    if (isBellPressed) {
                                      return Color(0xFF01BAAC); // Set the background color to black if pressed
                                    } else {
                                      return Color(0xFFEBF8F7); // Set the default background color
                                    }
                                  },
                                ),
                                side: MaterialStateProperty.all(BorderSide.none), // Remove the border
                                shape: MaterialStateProperty.all(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: Text('CASH',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: Colors.black),),
                              ),
                            ),
                          ),
                          SizedBox(width: 6,),
                          SizedBox(
                            height:45,
                            width: MediaQuery.of(context).size.width * 0.28, // Set the desired width
                            child: OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  isBellPressed = false;
                                  isTilePressed = true;
                                });
                              },
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                      (Set<MaterialState> states) {
                                    // Check if the button is pressed
                                    if (isTilePressed) {
                                      return Color(0xFF01BAAC); // Set the background color to black if pressed
                                    } else {
                                      return Color(0xFFEBF8F7); // Set the default background color
                                    }
                                  },
                                ),
                                side: MaterialStateProperty.all(BorderSide.none), // Remove the border
                                shape: MaterialStateProperty.all(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: Text('NRML',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: Colors.black),),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10,),
                    Divider(),
                    SizedBox(height: 8,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Show advanced options',style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF082431)),),
                        Icon(Icons.keyboard_arrow_down)
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: (MediaQuery.sizeOf(context).width-50)*0.48,
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Take Profit',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                ],
                              ),
                              SizedBox(height: 10,),
                              TextField(
                                decoration: InputDecoration(
                                  hintText: '1',
                                  hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                  filled: true,
                                  fillColor: Color(0xFFFFFFFF),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: BorderSide(color: Color(0xFFDDDDDD))
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),

                                    // Set the border color when the field is focused
                                  ),
                                  contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          width: (MediaQuery.sizeOf(context).width-50)*0.48,
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Stop Loss',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                ],
                              ),
                              SizedBox(height: 10,),
                              TextField(
                                decoration: InputDecoration(
                                  hintText: '1',
                                  hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                  filled: true,
                                  fillColor: Color(0xFFFFFFFF),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: BorderSide(color: Color(0xFFDDDDDD))
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),

                                    // Set the border color when the field is focused
                                  ),
                                  contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Divider()


                  ],
                ),
              ),
            ),
            Center(
              child: Text(
                'Investment Page',
                style: TextStyle(fontSize: 24),
              ),
            ),
          ]
        ),

      ),
    );
  }
}