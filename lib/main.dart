import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/accounts.dart';
import 'package:my_first_app/contact.dart';
import 'package:my_first_app/copytrading.dart';
import 'package:my_first_app/invest.dart';
import 'package:my_first_app/nav1.dart';
import 'package:my_first_app/notification.dart';
import 'package:my_first_app/open.dart';
import 'package:my_first_app/plan.dart';
import 'package:my_first_app/portfolio.dart';
import 'package:my_first_app/profit.dart';
import 'package:my_first_app/company.dart';
import 'package:my_first_app/demat.dart';
import 'package:my_first_app/fund.dart';
import 'package:my_first_app/navbar.dart';
import 'package:my_first_app/login.dart';
import 'package:my_first_app/admin.dart';
import 'package:my_first_app/strategy%20builder.dart';
import 'package:my_first_app/trading.dart';
import 'package:my_first_app/tutorial.dart';
import 'package:my_first_app/watchlist.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:badges/badges.dart' as badges;


void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: OpenScreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with SingleTickerProviderStateMixin{
  bool isButtonPressed = true;
  bool isClickedPressed = false;
  bool isTapPressed = false;

final assetImage = AssetImage('assets/Image/boy_logo_1.png');

late final PageController pageController;
int pageNo = 0;
late final Timer carasoueltimer ;
Timer getTimer(){
  return Timer.periodic(const Duration(seconds: 1), (timer) {
    if(pageNo == 5){
      pageNo=0;
    }
    pageController.animateToPage(pageNo, duration: const Duration(seconds: 1), curve: Curves.easeInOutCirc);
    pageNo++;
  });
}

  int _selectedIndex = 0;


  @override
  void initState() {
    pageController = PageController(
      initialPage: 0,
      viewportFraction: 0.85,
    );
    carasoueltimer = getTimer();
    super.initState();
  }


  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    Color customColor = Color(0xFFE73131);
    Color textColor = Color(0xFF04862D);
    Color text2Color = Color(0xFFFD6A65);
    Color text3Color = Color(0xFF121212);
    Color text4Color = Color(0xFFFFFFFF);
    Color text5Color = Color(0xFFB95960);
    Color text6Color = Color(0xFF07B54A);
    Color text7Color = Color(0xFF9BF6F3);
    Color text8Color = Color(0xFFF2E8FB);
    Color text9Color = Color(0xFFDBF8F6);
    Color text10Color = Color(0xFF8059A1);
    Color text11Color = Color(0xFF378D87);
    Color gainersColor = Colors.white;
    Color losersColor = Colors.white;
    Color volumeColor = Colors.white;
    Color myColor = Color(0xFF08EA04);
    Color text12Color = Color(0xFFFDFBFB);
    Color text13Color = Color(0xFFEBF8F7);


    Widget _buildNavItem(String imagePath, String label) {
      return Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10), // Set smaller border radius
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(imagePath, height: 17, width: 17),
            SizedBox(height: 1), // Adjust spacing between image and label
            Text(
              label,
              style: TextStyle(color: Colors.black,fontSize: 10,fontWeight: FontWeight.w500),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Color(0xFFF2E8FB), // Shadow color
              spreadRadius: 0.5, // Spread radius
              blurRadius: 25, // Blur radius
              offset: Offset(0, 6), // Offset of shadow
            ),
          ],
        ),
        child: CurvedNavigationBar(
          backgroundColor: Colors.transparent,
          buttonBackgroundColor: Color(0xFFE8D2FD),
          color: Color(0xFFF9F9F9),
          animationDuration: const Duration(milliseconds: 300),
          index: _selectedIndex,
          items: <Widget>[
            _buildNavItem('assets/Image/Home (1).png', 'Home'),
            _buildNavItem('assets/Image/watchlist.png', 'Watchlist'),
            _buildNavItem('assets/Image/graph_1.png', 'Trades'),
            _buildNavItem('assets/Image/graph_1.png', 'Portfolio'),
            _buildNavItem('assets/Image/setting.png', 'Account'),
          ],

        ),
      ),
      drawer: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Drawer(
          surfaceTintColor:Colors.white,
          backgroundColor: Colors.white,
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              Container(
                margin: EdgeInsets.only(top: 60, left: 10),
                color: Colors.white, // Adjust the color as desired
                height: 100, // Adjust the height of the header (increased to accommodate the title)
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MyHomePage(title: 'Flutter Container',),
                                ));
                          },
                          child: Image.asset(
                            'assets/Image/back.png', // Path to your image asset
                            width: 30, // Adjust width as needed
                            height: 30, // Adjust height as needed
                          ),
                        ),
                        Spacer(),
                        Text(
                          'My Account', // Your title name
                          style: TextStyle(
                            color: text3Color, // Adjust the text color
                            fontSize: 20, // Adjust the font size
                            fontWeight: FontWeight.bold, // Adjust the font weight as desired
                          ),
                        ),
                        Spacer(),

                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left:10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          CircleAvatar(
                            radius: 24, // Adjust the size of the avatar
                            backgroundImage: AssetImage('assets/Image/boy_logo_1.png'), // Add your avatar image
                          ),
                          SizedBox(width: 10), // Add spacing between avatar and text
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'Sanket Sawant', // Your name or username
                                style: TextStyle(
                                  color: Colors.black, // Adjust the text color
                                  fontSize: 20,
                                    fontFamily: 'Poppins'
                                ),
                              ),
                              Text(
                                'sanketb81@gmail.com', // Your email address
                                style: TextStyle(
                                  color: Colors.black, // Adjust the text color
                                  fontSize: 14,
                                  fontFamily: 'Poppins'
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(right: 30),
                            child: GestureDetector(
                                onTap: (){},
                                child: Image.asset('assets/Image/profile.png',height: 25,width: 25,)),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,),


              Padding(
                padding: EdgeInsets.only(left: 15,right: 15), // Adjust the horizontal margin as desired
                child: Container(
                  width: double.infinity,
                  height: 100,
                  decoration: BoxDecoration(
                    color: text13Color,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 20, height: 50), // Add SizedBox to enforce dimensions of the second container
                      Container(
                        margin: EdgeInsets.only(left: 0),
                        width: 55, // Adjust the width of the small container as desired
                        height: 55, // Adjust the height of the small container as desired
                        decoration: BoxDecoration(
                          color: text4Color, // Adjust the color of the small container as desired
                          borderRadius: BorderRadius.circular(10), // Adjust the border radius as desired
                        ),
                        child: Center(
                          child: SizedBox(
                            width: 35, // Adjust the width of the image as desired
                            height: 35, // Adjust the height of the image as desired
                            child: Image.asset(
                              'assets/Image/star.png', // Provide your image path here
                              fit: BoxFit.cover, // Adjust the fit of the image as desired
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8), // Adjust the spacing between the image container and text
                      Padding(
                        padding: const EdgeInsets.only(top: 26.5),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 62.5),
                              child: Text(
                                'Upgrade to Premium', // Add your text here
                                style: TextStyle(
                                  color: Colors.black, // Adjust the text color as desired
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Poppins'
                                ),
                              ),
                            ),
                            Text(
                              'Enjoy all benefits with no restrictions', // Add your text here
                              style: TextStyle(
                                  color: Colors.black, // Adjust the text color as desired
                                  fontSize: 14,
                                  fontWeight: FontWeight.w300,
                                  fontFamily: 'Poppins'
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 10,),
                      Padding(
                        padding: const EdgeInsets.only(top: 0),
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



              ListTile(
                title: Text('App',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 16),),

              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: GestureDetector(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20), // Adjust the border radius as desired
                      color: text12Color, // Adjust the color as desired
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(Icons.security),
                          title: Row(
                            children: [
                              Text(
                                'Security',
                                style: TextStyle(fontWeight: FontWeight.w400, fontFamily: 'Poppins', fontSize: 16),
                              ),
                              SizedBox(width: 10), // Adjust spacing between text and ">"
                              Icon(Icons.arrow_forward_ios, size: 16), // ">" symbol
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Mycompany()),
                            );
                          },
                        ),
                        Divider(color: Colors.grey[100]),
                        ListTile(
                          leading: Icon(Icons.notifications_none),
                          title: Row(
                            children: [
                              Text('Notifications'),
                              SizedBox(width: 10),
                              Icon(Icons.arrow_forward_ios, size: 16),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => AccountsPage()),
                            );
                          },
                        ),
                        Divider(color: Colors.grey[100]),
                        ListTile(
                          leading: Image.asset('assets/Image/trading.png', width: 24, height: 24),
                          title: Row(
                            children: [
                              Text('Trading'),
                              SizedBox(width: 10),
                              Icon(Icons.arrow_forward_ios, size: 16),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => PortfolioPage()),
                            );
                          },
                        ),
                        Divider(color: Colors.grey[100]),
                        ListTile(
                          leading: Image.asset('assets/Image/preference.png', width: 24, height: 24),
                          title: Row(
                            children: [
                              Text('Preferences'),
                              SizedBox(width: 10),
                              Icon(Icons.arrow_forward_ios, size: 16),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => FundPage()
                                ));
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              ListTile(
                title: Text('About Us',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 16),),

              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: GestureDetector(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20), // Adjust the border radius as desired
                      color: text12Color, // Adjust the color as desired
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          leading: Image.asset('assets/Image/preference.png', width: 24, height: 24),
                          title: Row(
                            children: [
                              Text(
                                'Price Alerts',
                                style: TextStyle(fontWeight: FontWeight.w400, fontFamily: 'Poppins', fontSize: 16),
                              ),
                              SizedBox(width: 10), // Adjust spacing between text and ">"
                              Icon(Icons.arrow_forward_ios, size: 16),
                            ],
                          ),

                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => DematPage()
                                ));
                          },
                        ),
                        Divider(color: Colors.grey[100],),
                        ListTile(
                          leading: Image.asset('assets/Image/connect.png', width: 24, height: 24),
                          title: Row(
                            children: [
                              Text('Share App'),
                              SizedBox(width: 10), // Adjust spacing between text and ">"
                              Icon(Icons.arrow_forward_ios, size: 16),
                            ],
                          ),

                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ProfitPage()
                                ));
                          },
                        ),
                        Divider(color: Colors.grey[100],),
                        ListTile(
                          leading: Image.asset('assets/Image/trading.png', width: 24, height: 24),
                          title: Row(
                            children: [
                              Text('About Us'),
                              SizedBox(width: 10), // Adjust spacing between text and ">"
                              Icon(Icons.arrow_forward_ios, size: 16),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => AdminPage()
                                ));
                          },
                        ),
                        Divider(color: Colors.grey[100],),
                        ListTile(
                          leading: Image.asset('assets/Image/preference.png', width: 24, height: 24),
                          title: Row(
                            children: [
                              Text('Preferences'),
                              SizedBox(width: 10), // Adjust spacing between text and ">"
                              Icon(Icons.arrow_forward_ios, size: 16),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => TutorialPage()
                                ));
                          },
                        ),
                        Divider(color: Colors.grey[100],),
                        ListTile(
                          leading: Image.asset('assets/Image/preference.png', width: 24, height: 24),
                          title: Row(
                            children: [
                              Text('Preferences'),
                              SizedBox(width: 10), // Adjust spacing between text and ">"
                              Icon(Icons.arrow_forward_ios, size: 16),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => TradingPage()
                                ));
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),


            ],
          ),
        ),
      ),


      appBar: AppBar(
          backgroundColor: Colors.transparent, // Set the background color to transparent
          elevation: 0,
    leading: Row(
      children: [
        Builder(
          builder: (context) {
            return GestureDetector(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: Container(
                height: 35,
                width: 35,
                margin: EdgeInsets.only(left: 20),
                child: Image.asset('assets/Image/boy_logo_1.png'),
              ),
            );
          }
        ),
      ],
    ),
    title:Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => PlanPage()
                    ));
              },
              child: Text('Hello Sanket!',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),),
            ),
            Container(
              child:Row(
                children:[ElevatedButton(onPressed: (){
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => WatchlistPage()
                      ));
                },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: customColor,
                      foregroundColor: Colors.white
                  ),
                  child: Text('Offline',style: TextStyle(fontFamily:'Poppin',fontSize: 8,fontWeight: FontWeight.w500,),)
              ),
                 IconButton(onPressed: (){
                   Navigator.push(
                       context,
                       MaterialPageRoute(
                           builder: (context) => NotificationPage()
                       ));
                      }, icon: Icon(Icons.notifications))

    ],
            ),)
          ],
        )
      ],
    )),

        body:SingleChildScrollView(
    child: Column(
      children: [
      SizedBox(
      height: 150,
      child: PageView.builder(
        controller: pageController,
        onPageChanged: (index) {
          setState(() {
            pageNo = index;
          });
        },
        itemBuilder: (context, index) {
          return AnimatedBuilder(
            animation: pageController,
            builder: (ctx, child) {
              // Adjust container content based on the index
              switch (index) {
                case 0:
                  return Container(
                    height: 100,
                    color: Colors.white70,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 125,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.grey,
                              width: 0.1
                            )
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10,top: 10),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        color: Color(0xffDBF8F6),
                                      ),
                                      child: Center(child: Text('Apple, Inc',style: TextStyle(fontSize: 10,fontWeight: FontWeight.w600,color: Color(0xff378D87)),)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('+0.66%',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: Color(0xff04862D)),),
                                    )
                                  ],
                                ),
                                SizedBox(height: 25,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Portfolio',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xff121212).withOpacity(0.9)),),
                                        Text('15,215.70',style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Color(0xff121212).withOpacity(0.9)),)
                                      ],
                                    ),
                                    Image.asset('assets/Image/Graph.png',width: 75,height: 30,fit: BoxFit.cover,)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 2),
                        Container(
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 125,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.grey,
                                  width: 0.1
                              )
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10,top: 10),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        color: Color(0xffF2E8FB),
                                      ),
                                      child: Center(child: Text('Apple, Inc',style: TextStyle(fontSize: 10,fontWeight: FontWeight.w600,color: Color(0xff8059A1)),)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('+0.66%',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: Color(0xffFD6A65)),),
                                    )
                                  ],
                                ),
                                SizedBox(height: 25,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Portfolio',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xff121212).withOpacity(0.9)),),
                                        Text('15,215.70',style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Color(0xff121212).withOpacity(0.9)),)
                                      ],
                                    ),
                                    Image.asset('assets/Image/Graph_2.png',width: 75,height: 30,fit: BoxFit.cover,)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 2),
                      ],
                    ),
                  );
                case 1:
                  return Container(
                    height: 100,
                    color: Colors.white70,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 125,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.grey,
                                  width: 0.1
                              )
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10,top: 10),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        color: Color(0xffDBF8F6),
                                      ),
                                      child: Center(child: Text('Apple, Inc',style: TextStyle(fontSize: 10,fontWeight: FontWeight.w600,color: Color(0xff378D87)),)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('+0.66%',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: Color(0xff04862D)),),
                                    )
                                  ],
                                ),
                                SizedBox(height: 25,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Portfolio',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xff121212).withOpacity(0.9)),),
                                        Text('15,215.70',style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Color(0xff121212).withOpacity(0.9)),)
                                      ],
                                    ),
                                    Image.asset('assets/Image/Graph.png',width: 75,height: 30,fit: BoxFit.cover,)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 2),
                        Container(
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 125,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.grey,
                                  width: 0.1
                              )
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10,top: 10),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        color: Color(0xffF2E8FB),
                                      ),
                                      child: Center(child: Text('Apple, Inc',style: TextStyle(fontSize: 10,fontWeight: FontWeight.w600,color: Color(0xff8059A1)),)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('+0.66%',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: Color(0xffFD6A65)),),
                                    )
                                  ],
                                ),
                                SizedBox(height: 25,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Portfolio',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xff121212).withOpacity(0.9)),),
                                        Text('15,215.70',style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Color(0xff121212).withOpacity(0.9)),)
                                      ],
                                    ),
                                    Image.asset('assets/Image/Graph_2.png',width: 75,height: 30,fit: BoxFit.cover,)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 2),
                      ],
                    ),
                  );
                case 2:
                  return Container(
                    height: 100,
                    color: Colors.white70,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 125,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.grey,
                                  width: 0.1
                              )
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10,top: 10),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        color: Color(0xffDBF8F6),
                                      ),
                                      child: Center(child: Text('Apple, Inc',style: TextStyle(fontSize: 10,fontWeight: FontWeight.w600,color: Color(0xff378D87)),)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('+0.66%',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: Color(0xff04862D)),),
                                    )
                                  ],
                                ),
                                SizedBox(height: 25,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Portfolio',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xff121212).withOpacity(0.9)),),
                                        Text('15,215.70',style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Color(0xff121212).withOpacity(0.9)),)
                                      ],
                                    ),
                                    Image.asset('assets/Image/Graph.png',width: 75,height: 30,fit: BoxFit.cover,)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 2),
                        Container(
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 125,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.grey,
                                  width: 0.1
                              )
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10,top: 10),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        color: Color(0xffF2E8FB),
                                      ),
                                      child: Center(child: Text('Apple, Inc',style: TextStyle(fontSize: 10,fontWeight: FontWeight.w600,color: Color(0xff8059A1)),)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('+0.66%',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: Color(0xffFD6A65)),),
                                    )
                                  ],
                                ),
                                SizedBox(height: 25,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Portfolio',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xff121212).withOpacity(0.9)),),
                                        Text('15,215.70',style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Color(0xff121212).withOpacity(0.9)),)
                                      ],
                                    ),
                                    Image.asset('assets/Image/Graph_2.png',width: 75,height: 30,fit: BoxFit.cover,)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 2),
                      ],
                    ),
                  );
                case 3:
                  return Container(
                    height: 100,
                    color: Colors.white70,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 125,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.grey,
                                  width: 0.1
                              )
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10,top: 10),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        color: Color(0xffDBF8F6),
                                      ),
                                      child: Center(child: Text('Apple, Inc',style: TextStyle(fontSize: 10,fontWeight: FontWeight.w600,color: Color(0xff378D87)),)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('+0.66%',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: Color(0xff04862D)),),
                                    )
                                  ],
                                ),
                                SizedBox(height: 25,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Portfolio',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xff121212).withOpacity(0.9)),),
                                        Text('15,215.70',style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Color(0xff121212).withOpacity(0.9)),)
                                      ],
                                    ),
                                    Image.asset('assets/Image/Graph.png',width: 75,height: 30,fit: BoxFit.cover,)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 2),
                        Container(
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 125,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.grey,
                                  width: 0.1
                              )
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10,top: 10),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        color: Color(0xffF2E8FB),
                                      ),
                                      child: Center(child: Text('Apple, Inc',style: TextStyle(fontSize: 10,fontWeight: FontWeight.w600,color: Color(0xff8059A1)),)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('+0.66%',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: Color(0xffFD6A65)),),
                                    )
                                  ],
                                ),
                                SizedBox(height: 25,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Portfolio',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xff121212).withOpacity(0.9)),),
                                        Text('15,215.70',style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Color(0xff121212).withOpacity(0.9)),)
                                      ],
                                    ),
                                    Image.asset('assets/Image/Graph_2.png',width: 75,height: 30,fit: BoxFit.cover,)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 2),
                      ],
                    ),
                  );
                case 4:
                  return Container(
                    height: 100,
                    color: Colors.white70,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 125,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.grey,
                                  width: 0.1
                              )
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10,top: 10),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        color: Color(0xffDBF8F6),
                                      ),
                                      child: Center(child: Text('Apple, Inc',style: TextStyle(fontSize: 10,fontWeight: FontWeight.w600,color: Color(0xff378D87)),)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('+0.66%',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: Color(0xff04862D)),),
                                    )
                                  ],
                                ),
                                SizedBox(height: 25,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Portfolio',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xff121212).withOpacity(0.9)),),
                                        Text('15,215.70',style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Color(0xff121212).withOpacity(0.9)),)
                                      ],
                                    ),
                                    Image.asset('assets/Image/Graph.png',width: 75,height: 30,fit: BoxFit.cover,)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 2),
                        Container(
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 125,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.grey,
                                  width: 0.1
                              )
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10,top: 10),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        color: Color(0xffF2E8FB),
                                      ),
                                      child: Center(child: Text('Apple, Inc',style: TextStyle(fontSize: 10,fontWeight: FontWeight.w600,color: Color(0xff8059A1)),)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('+0.66%',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: Color(0xffFD6A65)),),
                                    )
                                  ],
                                ),
                                SizedBox(height: 25,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Portfolio',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xff121212).withOpacity(0.9)),),
                                        Text('15,215.70',style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Color(0xff121212).withOpacity(0.9)),)
                                      ],
                                    ),
                                    Image.asset('assets/Image/Graph_2.png',width: 75,height: 30,fit: BoxFit.cover,)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 2),
                      ],
                    ),
                  );
                default:
                  return Container();
              }
            },
          );
        },
        itemCount: 10,
      ),
    ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
          5,
                (index) => Container(
              margin: EdgeInsets.all(2),
              child: Icon(
                Icons.circle,
                size: 12,
                color: pageNo == index ? Colors.blue : Colors.grey.shade300,
              ),
            ),
          ),
        ),
        SizedBox(height: 10,),
        Container(
          height: 180,
          width:  MediaQuery.of(context).size.width ,
          color: Colors.white60,
          child: Stack(
            children: [
              Positioned(
              left: 20,
                  top: 5,
                  right: 1,
                  child: GestureDetector(
                    onTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ContactPage()),
                      );
                    },
                      child: Image.asset('assets/Image/slider_1.png',height: 200,width:double.infinity,)))
            ],
          ),
        ),
        SizedBox(height: 2,),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 392.7,
              height: 45,
              color: Colors.white60,
              child: Stack(
                children: [
                  Positioned(
                    left: 22, // Adjust left position as needed
                    top: 7, // Adjust top position as needed
                    child: Container(
                      width: 30, // Width of the inner container
                      height: 30, // Height of the inner container
                      decoration: BoxDecoration(
                          color: text7Color,
                          borderRadius: BorderRadius.circular(10.0)
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24, // Adjust the left position as needed
                    top: 10, // Adjust the top position as needed
                    child: Image.asset(
                      'assets/Image/bussiness.png', // Replace 'assets/Image/icon_1.png' with the path to your second image asset
                      width: 25,
                      height: 25,
                    ),
                  ),
                  Positioned(
                    left: 50,
                    top: 5, // Adjust the position according to your needs
                    child: Container(
                      width: 130,
                      height: 25,
                      alignment: Alignment.center,
                      child: Text(
                        'Strategy Builder',
                        style: TextStyle(
                            fontSize: 15, // Adjust font size as needed
                            fontWeight: FontWeight.w600,
                            color: text3Color,
                            fontFamily: 'Poppins'
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 15,
                    top: 22, // Adjust the position according to your needs
                    child: Container(
                      width: 300,
                      height: 18,
                      alignment: Alignment.center,
                      child: Text(
                        'Create your own personalized strategy',
                        style: TextStyle(
                            fontSize: 12, // Adjust font size as needed
                            fontWeight: FontWeight.w400,
                            color: text3Color,
                            fontFamily: 'Poppins'
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Other widgets if any...
          ],
        ),
        Container(
          margin: EdgeInsets.only(top: 10),
          height: 115,
          width: MediaQuery.of(context).size.width ,
          color: text4Color,
          child: Row(
            children: [
              GestureDetector(
                onTap: (){
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => Copytrading()
                      ));
                },
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.425,
                  decoration: BoxDecoration(
                      color: text8Color,
                      borderRadius: BorderRadius.circular(10)
                  ),
                  margin: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.05),
                  child: Row(
                      children: [
                        Expanded(
                          flex: 5,
                          child: Container(
                            decoration: BoxDecoration(


                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 10),
                                  child: Text("Intraday",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Poppins',
                                      color: text10Color
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(top: 10),
                                  child: SizedBox(
                                    width: 25,
                                    child: Image.asset(
                                      'assets/Image/line.png',
                                      fit: BoxFit.contain, // Ensure the image fits inside the SizedBox
                                    ),
                                  ),
                                ),
                              ],

                            ),

                          ),
                        ),
                        Expanded(
                          flex: 5,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Image.asset('assets/Image/time.png',
                            ),

                          ),
                        ),
                      ]
                  ),
                ),
              ),
              GestureDetector(
                onTap: (){
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StrategyBuilder()
                      ));
                },
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.425,
                  decoration: BoxDecoration(
                    color: text9Color,
                    borderRadius: BorderRadius.circular(10)
                  ),
                  margin: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.05),
                  child: Row(
                      children: [
                        Expanded(
                          flex: 5,
                          child: Container(
                            decoration: BoxDecoration(


                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 10),
                                  child: Text("Technical",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Poppins',
                                        color: text11Color
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(top: 10),
                                  child: SizedBox(
                                    width: 25,
                                    child: Image.asset(
                                      'assets/Image/line_2.png',
                                      fit: BoxFit.contain, // Ensure the image fits inside the SizedBox
                                    ),
                                  ),
                                ),
                              ],

                            ),

                          ),
                        ),
                        Expanded(
                          flex: 5,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Image.asset('assets/Image/girl.png',
                              height: 90,
                            ),

                          ),
                        ),
                      ]
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 15,),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 392.7,
              height: 45,
              color: Colors.white60,
              child: Stack(
                children: [
                  Positioned(
                    left: 22, // Adjust left position as needed
                    top: 7, // Adjust top position as needed
                    child: Container(
                      width: 30, // Width of the inner container
                      height: 30, // Height of the inner container
                      decoration: BoxDecoration(
                          color: text7Color,
                          borderRadius: BorderRadius.circular(10.0)
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24, // Adjust the left position as needed
                    top: 10, // Adjust the top position as needed
                    child: Image.asset(
                      'assets/Image/top.png', // Replace 'assets/Image/icon_1.png' with the path to your second image asset
                      width: 25,
                      height: 25,
                    ),
                  ),
                  Positioned(
                    left: 55,
                    top: 5, // Adjust the position according to your needs
                    child: Container(
                      width: 85,
                      height: 18,
                      alignment: Alignment.center,
                      child: Text(
                        'Top Movers',
                        style: TextStyle(
                            fontSize: 15, // Adjust font size as needed
                            fontWeight: FontWeight.w600,
                            color: text3Color,
                            fontFamily: 'Poppins'
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 48.5,
                    top: 20, // Adjust the position according to your needs
                    child: Container(
                      width: 132,
                      height: 18,
                      alignment: Alignment.center,
                      child: Text(
                        'Top Stocks for trade',
                        style: TextStyle(
                            fontSize: 12, // Adjust font size as needed
                            fontWeight: FontWeight.w400,
                            color: text3Color,
                            fontFamily: 'Poppins'
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Other widgets if any...
          ],
        ),


        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      isButtonPressed = true;
                      isClickedPressed = false;
                      isTapPressed = false;
                    });
                  },
                  style: ButtonStyle(
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),

                      ),
                    ),
                    backgroundColor: isButtonPressed
                        ? MaterialStateProperty.all<Color>(
                      Color(0xFF08EA04).withOpacity(0.2),
                    )
                        : MaterialStateProperty.all<Color>(
                      Colors.grey[100]!, // Replace with your default color
                    ),
                    overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),
                    side: MaterialStateProperty.all<BorderSide>(BorderSide.none),
                  ),
                  child: Text('Gainers',
                    style: TextStyle(
                      color: isButtonPressed ? Colors.black : Color(0xFF272A30).withOpacity(0.5),),
                ),
              ),
              ),
              SizedBox(width: 5,),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      isButtonPressed = false;
                      isClickedPressed = true;
                      isTapPressed = false;
                    });
                  },
                  style: ButtonStyle(
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                        side: BorderSide(
                          color: isClickedPressed ? Color(0xFF08EA04) : Colors.grey, // Change the border color
                          width: 0.5, // Adjust the border width as needed
                        ),
                      ),
                    ),
                    backgroundColor: isClickedPressed
                        ? MaterialStateProperty.all<Color>(
                      Color(0xFF08EA04).withOpacity(0.2),
                    )
                        : MaterialStateProperty.all<Color>(
                      Colors.grey[100]!, // Replace with your default color
                    ),
                    overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),
                    side: MaterialStateProperty.all<BorderSide>(BorderSide.none),
                  ),
                  child: Text('Losers',
                    style: TextStyle(
                      color: isClickedPressed ? Colors.black : Color(0xFF272A30).withOpacity(0.5),),
                  ),
                ),
              ),
              SizedBox(width: 5,),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      isButtonPressed = false;
                      isClickedPressed = false;
                      isTapPressed = true;
                    });
                  },
                  style: ButtonStyle(
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                        side: isTapPressed ? BorderSide.none : BorderSide(color: Colors.transparent),
                      ),
                    ),
                      backgroundColor: isTapPressed
                          ? MaterialStateProperty.all<Color>(
                        Color(0xFF08EA04).withOpacity(0.2),
                      )
                          : MaterialStateProperty.all<Color>(
                        Colors.grey[100]!, // Replace with your default color
                      ),
                    overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),
                    side: MaterialStateProperty.all<BorderSide>(BorderSide.none)
                  ),
                  child: Text('Volume',
                    style: TextStyle(
                      color: isTapPressed ? Colors.black : Color(0xFF272A30).withOpacity(0.5),),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 0),
        // Display different containers based on button press
        if (isButtonPressed)
          Container(
            width: double.infinity,

            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Container(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        if (isClickedPressed)
          Container(

            width: double.infinity,

            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Container(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        if (isTapPressed)
          Container(

            width: double.infinity,

            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Container(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BTCUSDT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('116.56M',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(width: 30,),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('284.4',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Poppins'),),
                              Text('284.4',style: TextStyle(fontSize: 13,fontWeight: FontWeight.w300,fontFamily: 'Poppins'),)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: ElevatedButton(onPressed: (){},
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF2EBD85)), // Set the background color
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5), // Set the border radius
                                    // You can also specify other properties such as side if you want a border
                                  ),
                                ),
                              ),
                              child: Text('+9.12%',style: TextStyle(color: Color(0xFFFFFFFF)),)),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 392.7,
              height: 45,
              color: Colors.white60,
              child: Stack(
                children: [
                  Positioned(
                    left: 22, // Adjust left position as needed
                    top: 7, // Adjust top position as needed
                    child: Container(
                      width: 30, // Width of the inner container
                      height: 30, // Height of the inner container
                      decoration: BoxDecoration(
                          color: text7Color,
                          borderRadius: BorderRadius.circular(10.0)
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24, // Adjust the left position as needed
                    top: 10, // Adjust the top position as needed
                    child: Image.asset(
                      'assets/Image/bussiness.png', // Replace 'assets/Image/icon_1.png' with the path to your second image asset
                      width: 25,
                      height: 25,
                    ),
                  ),
                  Positioned(
                    left: 50,
                    top: 5, // Adjust the position according to your needs
                    child: Container(
                      width: 130,
                      height: 25,
                      alignment: Alignment.center,
                      child: Text(
                        'Strategy Builder',
                        style: TextStyle(
                            fontSize: 15, // Adjust font size as needed
                            fontWeight: FontWeight.w600,
                            color: text3Color,
                            fontFamily: 'Poppins'
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 15,
                    top: 22, // Adjust the position according to your needs
                    child: Container(
                      width: 300,
                      height: 18,
                      alignment: Alignment.center,
                      child: Text(
                        'Create your own personalized strategy',
                        style: TextStyle(
                            fontSize: 12, // Adjust font size as needed
                            fontWeight: FontWeight.w400,
                            color: text3Color,
                            fontFamily: 'Poppins'
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Other widgets if any...
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 25,right: 25,top: 15,bottom: 15),
          child: Container(
            height: 300,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
            gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF501EE0).withOpacity(0.92),Color(0xFF240F62).withOpacity(0.85)],
            ),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 6,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 25,left: 10,right: 10),
                      child: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Explore Strategy Builder',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 16,color: Colors.white),),
                            SizedBox(height: 10,),
                            Text('Personalized your own strategy with our technical tools and support.',style: TextStyle(fontWeight: FontWeight.w300,fontSize: 13,color: Colors.white),),
                            SizedBox(height: 25,),
                            Row(
                              children: [
                                Expanded(
                                    flex: 2,
                                    child: Image.asset('assets/Image/graph1.png')),
                                SizedBox(width: 5,),
                                Expanded(
                                  flex: 8,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('30+ technical indicators',style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600
                                      ),),
                                      Text('We offer 30+ technical indicators to create strategy',style: TextStyle(
                                        fontSize: 10,
                                          color: Color(0xFFCCCACA)
                                      ),)
                                    ],
                                  ),
                                )
                              ],
                            ),
                            SizedBox(height: 25,),
                            Row(
                              children: [
                                Expanded(
                                    flex: 2,
                                    child: Image.asset('assets/Image/graph1.png')),
                                SizedBox(width: 5,),
                                Expanded(
                                  flex: 8,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('30+ technical indicators',style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600
                                      ),),
                                      Text('We offer 30+ technical indicators to create strategy',style: TextStyle(
                                          fontSize: 10,
                                          color: Color(0xFFCCCACA)
                                      ),)
                                    ],
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    )),
                Expanded(
                  flex: 4,
                    child: Padding(
                      padding: const EdgeInsets.only(top:10,bottom: 40,left: 10,right: 10),
                      child: Container(
                        child: Column(
                          children: [
                            Image.asset('assets/Image/strategy.png',height: 200,),
                            Spacer(),
                            OutlinedButton(onPressed: (){},
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  side: BorderSide.none,
                                ),
                                child: Text('Explore Now',style: TextStyle(fontSize: 12,color: Colors.black,fontWeight: FontWeight.bold),))
                          ],
                        )
                      ),
                    ))
              ],
            ),
            ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 392.7,
              height: 40,
              color: Colors.white60,
              child: Stack(
                children: [
                  Positioned(
                    left: 22, // Adjust left position as needed
                    top: 7, // Adjust top position as needed
                    child: Container(
                      width: 30, // Width of the inner container
                      height: 30, // Height of the inner container
                      decoration: BoxDecoration(
                          color: text7Color,
                          borderRadius: BorderRadius.circular(10.0)
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24, // Adjust the left position as needed
                    top: 10, // Adjust the top position as needed
                    child: Image.asset(
                      'assets/Image/bussiness.png', // Replace 'assets/Image/icon_1.png' with the path to your second image asset
                      width: 25,
                      height: 25,
                    ),
                  ),
                  Positioned(
                    left: 50,
                    top: 5, // Adjust the position according to your needs
                    child: Container(
                      width: 130,
                      height: 25,
                      alignment: Alignment.center,
                      child: Text(
                        'Strategy Builder',
                        style: TextStyle(
                            fontSize: 15, // Adjust font size as needed
                            fontWeight: FontWeight.w600,
                            color: text3Color,
                            fontFamily: 'Poppins'
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 15,
                    top: 22, // Adjust the position according to your needs
                    child: Container(
                      width: 300,
                      height: 18,
                      alignment: Alignment.center,
                      child: Text(
                        'Create your own personalized strategy',
                        style: TextStyle(
                            fontSize: 12, // Adjust font size as needed
                            fontWeight: FontWeight.w400,
                            color: text3Color,
                            fontFamily: 'Poppins'
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Other widgets if any...
          ],
        ),


        Container(
          height: 200,
          child: Padding(
            padding: const EdgeInsets.only(left: 22,right: 22,bottom: 22,top: 18),
            child: badges.Badge(
              badgeContent: Text('Hot', style: TextStyle(color: Colors.white)),
              badgeStyle: badges.BadgeStyle(
                shape: badges.BadgeShape.square,
                badgeColor: Colors.red,
                padding: EdgeInsets.only(left: 15,right: 15,bottom: 5,top: 5),
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
                elevation: 0,
              ),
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
                            backgroundColor: Color(0xFF01BAAC),
                            side: BorderSide(color: Colors.transparent),
                          ),

                          child: Text('Subscribe',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w600,fontSize: 15,color: Color(0xFFFFFFFF)),),),
                      )
                    ],
                  )

              ),
            ),
          ),
        ),

      ],
    ),
          ),



    );
  }
}




