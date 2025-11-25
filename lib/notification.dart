import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:my_first_app/main.dart';


class NotificationPage extends StatefulWidget {
  @override
  _NotificationPageState createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedIndex = 0;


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

  Widget _buildNavItem(String imagePath, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(imagePath, height: 26, width: 26),
        SizedBox(height: 1), // Adjust spacing between image and label
        Text(
          label,
          style: TextStyle(color: Color(0xFF505253),fontSize: 10),
        ),
      ],
    );
  }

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
                width: 24,
                height: 24,
              ),
            ),
            Spacer(),
            Text(
              'Notifications',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            Icon(Icons.cleaning_services_outlined)
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          labelStyle: TextStyle(
            fontSize: 15, // Adjust font size as needed
            fontWeight: FontWeight.bold, // Adjust font weight as needed
            color: Color(0xFF0F8B87), // Adjust text color as needed
          ),
          tabs: [
            Tab(text: 'All 45+'),
            Tab(text: 'Trading 78+'),
            Tab(text: 'Promotions'),
          ],
          indicator: BoxDecoration(
            border: Border(
              bottom: BorderSide(width: 3,color: Color(0xFF0F8B87)), // Adjust thickness and color as needed
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Content for Tab 1
          Padding(
            padding: const EdgeInsets.all(10),
            child: SingleChildScrollView(
              child: Container(
              
                width: double.infinity,
              
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            flex:1,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.only(left: 6,right: 6,top: 8),
                                child: Image.asset('assets/Image/gift.png',height: 20,width: 20,alignment: Alignment.topCenter,),
                              ),
                        )),
                        Expanded(
                            flex:9,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  children: [
                                    Text('2024 Wheel of Fortune - deposit EUR and BRL to win SENK, OX',style: TextStyle(fontSize: 16,fontFamily: 'Poppins',fontWeight: FontWeight.w600,color: Color(0xFF272A30)),),
                                    SizedBox(height: 12,),
                                    Image.asset('assets/Image/chat.png'),
                                    SizedBox(height: 12,),
                                    Text('Everyone is a winner ! Deposit > 200 USDT in EUR and BRL and spin the wheel.',style: TextStyle(fontSize: 14,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF000000).withOpacity(0.7)),),
                                    SizedBox(height: 2,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('2024-01-12 18:29:40',style: TextStyle(fontSize: 13,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF818197)),),
                                        SizedBox(
                                          height: 30,
                                          child: TextButton(onPressed: (){},
                                              child: Text('Show more',style: TextStyle(fontSize: 13),)),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                        )),
              
                      ],
                    ),
                    Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            flex:1,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.only(left: 4,right: 4,top: 8),
                                child: Image.asset('assets/Image/mail.png',height: 20,width: 20,alignment: Alignment.topCenter,),
                              ),
                            )),
                        Expanded(
                            flex:9,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('BTCUSDT order placement',style: TextStyle(fontSize: 16,fontFamily: 'Poppins',fontWeight: FontWeight.w600,color: Color(0xFF272A30)),),
                                    SizedBox(height: 8,),
                                    Text('Everyone is a winner ! Deposit > 200 USDT in EUR and BRL and spin the wheel.',style: TextStyle(fontSize: 14,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF000000).withOpacity(0.7)),),
                                    SizedBox(height: 8,),
                                    Text('2024-01-12 18:29:40',style: TextStyle(fontSize: 13,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF818197)),),
                                  ],
                                ),
                              ),
                            )),
              
                      ],
                    ),
                    Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            flex:1,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.only(left: 4,right: 4,top: 8),
                                child: Image.asset('assets/Image/mail.png',height: 20,width: 20,alignment: Alignment.topCenter,),
                              ),
                            )),
                        Expanded(
                            flex:9,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('BTCUSDT order placement',style: TextStyle(fontSize: 16,fontFamily: 'Poppins',fontWeight: FontWeight.w600,color: Color(0xFF272A30)),),
                                    SizedBox(height: 8,),
                                    Text('Everyone is a winner ! Deposit > 200 USDT in EUR and BRL and spin the wheel.',style: TextStyle(fontSize: 14,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF000000).withOpacity(0.7)),),
                                    SizedBox(height: 8,),
                                    Text('2024-01-12 18:29:40',style: TextStyle(fontSize: 13,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF818197)),),
                                  ],
                                ),
                              ),
                            )),
              
                      ],
                    ),
                    Divider()
                  ],
                ),
              ),
            ),
          ),
          // Content for Tab 2
          Padding(
            padding: const EdgeInsets.all(10),
            child: SingleChildScrollView(
              child: Container(
              
                width: double.infinity,
              
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            flex:1,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.only(left: 6,right: 6,top: 8),
                                child: Image.asset('assets/Image/gift.png',height: 20,width: 20,alignment: Alignment.topCenter,),
                              ),
                            )),
                        Expanded(
                            flex:9,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  children: [
                                    Text('2024 Wheel of Fortune - deposit EUR and BRL to win SENK, OX',style: TextStyle(fontSize: 16,fontFamily: 'Poppins',fontWeight: FontWeight.w600,color: Color(0xFF272A30)),),
                                    SizedBox(height: 12,),
                                    Image.asset('assets/Image/chat.png'),
                                    SizedBox(height: 12,),
                                    Text('Everyone is a winner ! Deposit > 200 USDT in EUR and BRL and spin the wheel.',style: TextStyle(fontSize: 14,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF000000).withOpacity(0.7)),),
                                    SizedBox(height: 2,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('2024-01-12 18:29:40',style: TextStyle(fontSize: 13,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF818197)),),
                                        SizedBox(
                                          height: 30,
                                          child: TextButton(onPressed: (){},
                                              child: Text('Show more',style: TextStyle(fontSize: 13),)),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            )),
              
                      ],
                    ),
                    Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            flex:1,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.only(left: 4,right: 4,top: 8),
                                child: Image.asset('assets/Image/mail.png',height: 20,width: 20,alignment: Alignment.topCenter,),
                              ),
                            )),
                        Expanded(
                            flex:9,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('BTCUSDT order placement',style: TextStyle(fontSize: 16,fontFamily: 'Poppins',fontWeight: FontWeight.w600,color: Color(0xFF272A30)),),
                                    SizedBox(height: 8,),
                                    Text('Everyone is a winner ! Deposit > 200 USDT in EUR and BRL and spin the wheel.',style: TextStyle(fontSize: 14,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF000000).withOpacity(0.7)),),
                                    SizedBox(height: 8,),
                                    Text('2024-01-12 18:29:40',style: TextStyle(fontSize: 13,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF818197)),),
                                  ],
                                ),
                              ),
                            )),
              
                      ],
                    ),
                    Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            flex:1,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.only(left: 4,right: 4,top: 8),
                                child: Image.asset('assets/Image/mail.png',height: 20,width: 20,alignment: Alignment.topCenter,),
                              ),
                            )),
                        Expanded(
                            flex:9,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('BTCUSDT order placement',style: TextStyle(fontSize: 16,fontFamily: 'Poppins',fontWeight: FontWeight.w600,color: Color(0xFF272A30)),),
                                    SizedBox(height: 8,),
                                    Text('Everyone is a winner ! Deposit > 200 USDT in EUR and BRL and spin the wheel.',style: TextStyle(fontSize: 14,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF000000).withOpacity(0.7)),),
                                    SizedBox(height: 8,),
                                    Text('2024-01-12 18:29:40',style: TextStyle(fontSize: 13,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF818197)),),
                                  ],
                                ),
                              ),
                            )),
              
                      ],
                    ),
                    Divider()
                  ],
                ),
              ),
            ),
          ),
          // Content for Tab 3
          Padding(
            padding: const EdgeInsets.all(10),
            child: SingleChildScrollView(
              child: Container(
              
                width: double.infinity,
              
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            flex:1,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.only(left: 6,right: 6,top: 8),
                                child: Image.asset('assets/Image/gift.png',height: 20,width: 20,alignment: Alignment.topCenter,),
                              ),
                            )),
                        Expanded(
                            flex:9,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  children: [
                                    Text('2024 Wheel of Fortune - deposit EUR and BRL to win SENK, OX',style: TextStyle(fontSize: 16,fontFamily: 'Poppins',fontWeight: FontWeight.w600,color: Color(0xFF272A30)),),
                                    SizedBox(height: 12,),
                                    Image.asset('assets/Image/chat.png'),
                                    SizedBox(height: 12,),
                                    Text('Everyone is a winner ! Deposit > 200 USDT in EUR and BRL and spin the wheel.',style: TextStyle(fontSize: 14,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF000000).withOpacity(0.7)),),
                                    SizedBox(height: 2,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('2024-01-12 18:29:40',style: TextStyle(fontSize: 13,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF818197)),),
                                        SizedBox(
                                          height: 30,
                                          child: TextButton(onPressed: (){},
                                              child: Text('Show more',style: TextStyle(fontSize: 13),)),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            )),
              
                      ],
                    ),
                    Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            flex:1,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.only(left: 4,right: 4,top: 8),
                                child: Image.asset('assets/Image/mail.png',height: 20,width: 20,alignment: Alignment.topCenter,),
                              ),
                            )),
                        Expanded(
                            flex:9,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('BTCUSDT order placement',style: TextStyle(fontSize: 16,fontFamily: 'Poppins',fontWeight: FontWeight.w600,color: Color(0xFF272A30)),),
                                    SizedBox(height: 8,),
                                    Text('Everyone is a winner ! Deposit > 200 USDT in EUR and BRL and spin the wheel.',style: TextStyle(fontSize: 14,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF000000).withOpacity(0.7)),),
                                    SizedBox(height: 8,),
                                    Text('2024-01-12 18:29:40',style: TextStyle(fontSize: 13,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF818197)),),
                                  ],
                                ),
                              ),
                            )),
              
                      ],
                    ),
                    Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            flex:1,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.only(left: 4,right: 4,top: 8),
                                child: Image.asset('assets/Image/mail.png',height: 20,width: 20,alignment: Alignment.topCenter,),
                              ),
                            )),
                        Expanded(
                            flex:9,
                            child: Container(
              
              
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('BTCUSDT order placement',style: TextStyle(fontSize: 16,fontFamily: 'Poppins',fontWeight: FontWeight.w600,color: Color(0xFF272A30)),),
                                    SizedBox(height: 8,),
                                    Text('Everyone is a winner ! Deposit > 200 USDT in EUR and BRL and spin the wheel.',style: TextStyle(fontSize: 14,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF000000).withOpacity(0.7)),),
                                    SizedBox(height: 8,),
                                    Text('2024-01-12 18:29:40',style: TextStyle(fontSize: 13,fontFamily: 'Poppins',fontWeight: FontWeight.w500,color: Color(0xFF818197)),),
                                  ],
                                ),
                              ),
                            )),
              
                      ],
                    ),
                    Divider()
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
