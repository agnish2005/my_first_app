import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/invest.dart';
import 'package:my_first_app/main.dart';
import 'package:my_first_app/signup.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';


class WatchlistPage extends StatefulWidget {
  @override
  State<WatchlistPage> createState() => _WatchlistPageState();
}


class _WatchlistPageState extends State<WatchlistPage>with SingleTickerProviderStateMixin{
  TextEditingController _controller = TextEditingController();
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

  @override
  Widget build(BuildContext context) {
    Widget _buildNavItem(String imagePath, String label) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath, height: 26, width: 26),
          SizedBox(height: 1), // Adjust spacing between image and label
          Text(
            label,
            style: TextStyle(color: Color(0xFF505253), fontSize: 10),
          ),
        ],
      );
    }

    return Scaffold(

        appBar: AppBar(
          backgroundColor: Colors.transparent,
          // Set the background color to transparent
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
          title: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Hello Sanket!',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),),
                  Container(
                    child: Row(
                      children: [ElevatedButton(onPressed: () {},
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFFE73131),
                              foregroundColor: Colors.white
                          ),
                          child: Text('Offline', style: TextStyle(
                            fontFamily: 'Poppin',
                            fontSize: 8,
                            fontWeight: FontWeight.w500,),)
                      ),
                        IconButton(onPressed: () {
                          Scaffold.of(context).openDrawer();
                        }, icon: Icon(Icons.notifications))

                      ],
                    ),)
                ],
              )
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Container(
              child: Column(
                children: [
                  TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Search eg: BTCUSDT',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Color(0xFFF5F5F5),
                      // Set the background color
                      contentPadding: EdgeInsets.symmetric(
                          vertical: 12.0, horizontal: 16.0),
                    ),
                    onChanged: (value) {
                      // Implement search functionality here
                    },
                  ),
                  SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: (MediaQuery
                            .sizeOf(context)
                            .width - 50) * 0.48,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("BANKNIFTY", style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Poppins',
                                    fontSize: 15,
                                    color: Color(0xFF272A30)),),
                                GestureDetector(
                                    onTap: () {},
                                    child: Icon(Icons.arrow_drop_down))
                              ],
                            ),
                            SizedBox(height: 10,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("45200.34", style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Poppins',
                                    fontSize: 15,
                                    color: Color(0xFF818197)),),
                                Text("+100", style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Poppins',
                                    fontSize: 15,
                                    color: Color(0xFF18B744)),)
                              ],
                            )
                          ],
                        ),
                      ),

                      Container(
                        width: (MediaQuery
                            .sizeOf(context)
                            .width - 50) * 0.48,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("NIFTY", style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Poppins',
                                    fontSize: 15,
                                    color: Color(0xFF272A30)),),
                                Icon(Icons.arrow_drop_down)
                              ],
                            ),
                            SizedBox(height: 10,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("45200.34", style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Poppins',
                                    fontSize: 15,
                                    color: Color(0xFF818197)),),
                                Text("+100", style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Poppins',
                                    fontSize: 15,
                                    color: Color(0xFF18B744)),)
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 15,),
                  Divider(),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Name/Vol', style: TextStyle(fontSize: 16,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'Poppins',
                                color: Color(0xFF818197)),),

                          ],
                        ),
                      ),
                      SizedBox(width: 30,),
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Last Price', style: TextStyle(fontSize: 16,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'Poppins',
                                color: Color(0xFF818197)),),
                          ],
                        ),
                      ),
                      SizedBox(

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('24h chg%', style: TextStyle(fontSize: 16,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'Poppins',
                                color: Color(0xFF818197)),),
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 20,),
                  Container(
                    child: Column(
                      children: [
                        Dismissible(
                          key: UniqueKey(),
                          background: Padding(
                            padding: const EdgeInsets.only(left: 25),
                            child: Container(
                              color: Colors.red.withOpacity(0.5),
                              // Background color when swiping to delete
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    child: Icon(Icons.delete,
                                        color: Colors.black.withOpacity(0.5)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          child: GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                builder: (BuildContext context) {
                                  return ClipRRect(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(30),
                                      topRight: Radius.circular(30),
                                    ),
                                    child: Container(
                                        height: 180,
                                        decoration: BoxDecoration(
                                          color: Color(0xFFFFFFFF),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(20),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .end,
                                                children: [
                                                  GestureDetector(
                                                      onTap: () {
                                                        Navigator.pop(context);
                                                      },
                                                      child: Icon(Icons.close))
                                                ],
                                              ),
                                              SizedBox(height: 10,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .spaceBetween,
                                                children: [
                                                  Text('ITC', style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight: FontWeight
                                                          .w600,
                                                      fontFamily: 'Poppins',
                                                      color: Colors.black),),
                                                  Text('442.90',
                                                    style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight: FontWeight
                                                            .w600,
                                                        fontFamily: 'Poppins',
                                                        color: Colors.black),),
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .start,
                                                children: [
                                                  Text('NSE', style: TextStyle(
                                                      fontWeight: FontWeight
                                                          .w500,
                                                      fontSize: 13,
                                                      color: Color(
                                                          0xFF818197)),),
                                                  Spacer(),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment
                                                        .end,
                                                    children: [
                                                      Image.asset(
                                                        'assets/Image/sendletter.png',
                                                        height: 20, width: 20,),
                                                      Text('+1.35 (0.35%)',
                                                        style: TextStyle(
                                                            fontWeight: FontWeight
                                                                .w500,
                                                            fontSize: 13,
                                                            color: Color(
                                                                0xFF1AAC3A)),)
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 10,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .spaceBetween,
                                                children: [
                                                  OutlinedButton(onPressed: () {
                                                    Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (
                                                                context) =>
                                                                InvestPage()
                                                        ));
                                                  },
                                                      style: OutlinedButton
                                                          .styleFrom(
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius
                                                                .circular(10),
                                                          ),
                                                          fixedSize: Size(
                                                              (MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .width - 50) *
                                                                  0.48, 20),
                                                          backgroundColor: Color(
                                                              0xFF229D36),
                                                          side: BorderSide.none
                                                      ),
                                                      child: Text('Buy',
                                                        style: TextStyle(
                                                            fontFamily: 'Poppins',
                                                            fontWeight: FontWeight
                                                                .w500,
                                                            fontSize: 15,
                                                            color: Color(
                                                                0xFFFFFFFF)),)),
                                                  OutlinedButton(
                                                      onPressed: () {},

                                                      style: OutlinedButton
                                                          .styleFrom(
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius
                                                                .circular(10),

                                                          ),
                                                          fixedSize: Size(
                                                              (MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .width - 50) *
                                                                  0.48, 20),
                                                          backgroundColor: Color(
                                                              0xFFE73737),
                                                          side: BorderSide.none
                                                      ),
                                                      child: Text('Sell',
                                                        style: TextStyle(
                                                            fontFamily: 'Poppins',
                                                            fontWeight: FontWeight
                                                                .w500,
                                                            fontSize: 15,
                                                            color: Color(
                                                                0xFFFFFFFF)),))
                                                ],
                                              ),

                                            ],
                                          ),
                                        )
                                    ),
                                  );
                                },);
                            },
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment
                                        .start,
                                    children: [
                                      Text('BTCUSDT', style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Poppins'),),
                                      Text('116.56M', style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w300,
                                          fontFamily: 'Poppins'),)
                                    ],
                                  ),
                                ),
                                SizedBox(width: 30,),
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment
                                        .start,
                                    children: [
                                      Text('284.4', style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Poppins'),),
                                      Text('284.4', style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w300,
                                          fontFamily: 'Poppins'),)
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 30,
                                  child: ElevatedButton(onPressed: () {
                                    showModalBottomSheet(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return ClipRRect(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(30),
                                            topRight: Radius.circular(30),
                                          ),
                                          child: Container(
                                              height: 180,
                                              decoration: BoxDecoration(
                                                color: Color(0xFFFFFFFF),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                    20),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment
                                                          .end,
                                                      children: [
                                                        GestureDetector(
                                                            onTap: () {
                                                              Navigator.pop(
                                                                  context);
                                                            },
                                                            child: Icon(
                                                                Icons.close))
                                                      ],
                                                    ),
                                                    SizedBox(height: 10,),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment
                                                          .spaceBetween,
                                                      children: [
                                                        Text('ITC',
                                                          style: TextStyle(
                                                              fontSize: 16,
                                                              fontWeight: FontWeight
                                                                  .w600,
                                                              fontFamily: 'Poppins',
                                                              color: Colors
                                                                  .black),),
                                                        Text('442.90',
                                                          style: TextStyle(
                                                              fontSize: 16,
                                                              fontWeight: FontWeight
                                                                  .w600,
                                                              fontFamily: 'Poppins',
                                                              color: Colors
                                                                  .black),),
                                                      ],
                                                    ),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment
                                                          .start,
                                                      children: [
                                                        Text('NSE',
                                                          style: TextStyle(
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: 13,
                                                              color: Color(
                                                                  0xFF818197)),),
                                                        Spacer(),
                                                        Row(
                                                          mainAxisAlignment: MainAxisAlignment
                                                              .end,
                                                          children: [
                                                            Image.asset(
                                                              'assets/Image/sendletter.png',
                                                              height: 20,
                                                              width: 20,),
                                                            Text(
                                                              '+1.35 (0.35%)',
                                                              style: TextStyle(
                                                                  fontWeight: FontWeight
                                                                      .w500,
                                                                  fontSize: 13,
                                                                  color: Color(
                                                                      0xFF1AAC3A)),)
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(height: 10,),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment
                                                          .spaceBetween,
                                                      children: [
                                                        OutlinedButton(
                                                            onPressed: () {
                                                              Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                      builder: (
                                                                          context) =>
                                                                          InvestPage()
                                                                  ));
                                                            },
                                                            style: OutlinedButton
                                                                .styleFrom(
                                                                shape: RoundedRectangleBorder(
                                                                  borderRadius: BorderRadius
                                                                      .circular(
                                                                      10),
                                                                ),
                                                                fixedSize: Size(
                                                                    (MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .width -
                                                                        50) *
                                                                        0.48,
                                                                    20),
                                                                backgroundColor: Color(
                                                                    0xFF229D36),
                                                                side: BorderSide
                                                                    .none
                                                            ),
                                                            child: Text('Buy',
                                                              style: TextStyle(
                                                                  fontFamily: 'Poppins',
                                                                  fontWeight: FontWeight
                                                                      .w500,
                                                                  fontSize: 15,
                                                                  color: Color(
                                                                      0xFFFFFFFF)),)),
                                                        OutlinedButton(
                                                            onPressed: () {},

                                                            style: OutlinedButton
                                                                .styleFrom(
                                                                shape: RoundedRectangleBorder(
                                                                  borderRadius: BorderRadius
                                                                      .circular(
                                                                      10),

                                                                ),
                                                                fixedSize: Size(
                                                                    (MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .width -
                                                                        50) *
                                                                        0.48,
                                                                    20),
                                                                backgroundColor: Color(
                                                                    0xFFE73737),
                                                                side: BorderSide
                                                                    .none
                                                            ),
                                                            child: Text('Sell',
                                                              style: TextStyle(
                                                                  fontFamily: 'Poppins',
                                                                  fontWeight: FontWeight
                                                                      .w500,
                                                                  fontSize: 15,
                                                                  color: Color(
                                                                      0xFFFFFFFF)),))
                                                      ],
                                                    ),

                                                  ],
                                                ),
                                              )
                                          ),
                                        );
                                      },);
                                  },
                                      style: ButtonStyle(
                                        backgroundColor: MaterialStateProperty
                                            .all<Color>(Color(0xFF2EBD85)),
                                        // Set the background color
                                        shape: MaterialStateProperty.all<
                                            RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                                5), // Set the border radius
                                            // You can also specify other properties such as side if you want a border
                                          ),
                                        ),
                                      ),
                                      child: Text('+9.12%', style: TextStyle(
                                          color: Color(0xFFFFFFFF)),)),
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 15,),
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('BTCUSDT', style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins'),),
                                  Text('116.56M', style: TextStyle(fontSize: 13,
                                      fontWeight: FontWeight.w300,
                                      fontFamily: 'Poppins'),)
                                ],
                              ),
                            ),
                            SizedBox(width: 30,),
                            Expanded(
                              flex: 1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('284.4', style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins'),),
                                  Text('284.4', style: TextStyle(fontSize: 13,
                                      fontWeight: FontWeight.w300,
                                      fontFamily: 'Poppins'),)
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 30,
                              child: ElevatedButton(onPressed: () {},
                                  style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.all<
                                        Color>(Color(0xFFF5465D)),
                                    // Set the background color
                                    shape: MaterialStateProperty.all<
                                        RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            5), // Set the border radius
                                        // You can also specify other properties such as side if you want a border
                                      ),
                                    ),
                                  ),
                                  child: Text('+9.12%', style: TextStyle(
                                      color: Color(0xFFFFFFFF)),)),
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
                                  Text('BTCUSDT', style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins'),),
                                  Text('116.56M', style: TextStyle(fontSize: 13,
                                      fontWeight: FontWeight.w300,
                                      fontFamily: 'Poppins'),)
                                ],
                              ),
                            ),
                            SizedBox(width: 30,),
                            Expanded(
                              flex: 1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('284.4', style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins'),),
                                  Text('284.4', style: TextStyle(fontSize: 13,
                                      fontWeight: FontWeight.w300,
                                      fontFamily: 'Poppins'),)
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 30,
                              child: ElevatedButton(onPressed: () {},
                                  style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.all<
                                        Color>(Color(0xFF2EBD85)),
                                    // Set the background color
                                    shape: MaterialStateProperty.all<
                                        RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            5), // Set the border radius
                                        // You can also specify other properties such as side if you want a border
                                      ),
                                    ),
                                  ),
                                  child: Text('+9.12%', style: TextStyle(
                                      color: Color(0xFFFFFFFF)),)),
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
                                  Text('BTCUSDT', style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins'),),
                                  Text('116.56M', style: TextStyle(fontSize: 13,
                                      fontWeight: FontWeight.w300,
                                      fontFamily: 'Poppins'),)
                                ],
                              ),
                            ),
                            SizedBox(width: 30,),
                            Expanded(
                              flex: 1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('284.4', style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins'),),
                                  Text('284.4', style: TextStyle(fontSize: 13,
                                      fontWeight: FontWeight.w300,
                                      fontFamily: 'Poppins'),)
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 30,
                              child: ElevatedButton(onPressed: () {},
                                  style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.all<
                                        Color>(Color(0xFFF5465D)),
                                    // Set the background color
                                    shape: MaterialStateProperty.all<
                                        RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            5), // Set the border radius
                                        // You can also specify other properties such as side if you want a border
                                      ),
                                    ),
                                  ),
                                  child: Text('+9.12%', style: TextStyle(
                                      color: Color(0xFFFFFFFF)),)),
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
                                  Text('BTCUSDT', style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins'),),
                                  Text('116.56M', style: TextStyle(fontSize: 13,
                                      fontWeight: FontWeight.w300,
                                      fontFamily: 'Poppins'),)
                                ],
                              ),
                            ),
                            SizedBox(width: 30,),
                            Expanded(
                              flex: 1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('284.4', style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins'),),
                                  Text('284.4', style: TextStyle(fontSize: 13,
                                      fontWeight: FontWeight.w300,
                                      fontFamily: 'Poppins'),)
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 30,
                              child: ElevatedButton(onPressed: () {},
                                  style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.all<
                                        Color>(Color(0xFF2EBD85)),
                                    // Set the background color
                                    shape: MaterialStateProperty.all<
                                        RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            5), // Set the border radius
                                        // You can also specify other properties such as side if you want a border
                                      ),
                                    ),
                                  ),
                                  child: Text('+9.12%', style: TextStyle(
                                      color: Color(0xFFFFFFFF)),)),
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
                                  Text('BTCUSDT', style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins'),),
                                  Text('116.56M', style: TextStyle(fontSize: 13,
                                      fontWeight: FontWeight.w300,
                                      fontFamily: 'Poppins'),)
                                ],
                              ),
                            ),
                            SizedBox(width: 30,),
                            Expanded(
                              flex: 1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('284.4', style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins'),),
                                  Text('284.4', style: TextStyle(fontSize: 13,
                                      fontWeight: FontWeight.w300,
                                      fontFamily: 'Poppins'),)
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 30,
                              child: ElevatedButton(onPressed: () {},
                                  style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.all<
                                        Color>(Color(0xFFF5465D)),
                                    // Set the background color
                                    shape: MaterialStateProperty.all<
                                        RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            5), // Set the border radius
                                        // You can also specify other properties such as side if you want a border
                                      ),
                                    ),
                                  ),
                                  child: Text('+9.12%', style: TextStyle(
                                      color: Color(0xFFFFFFFF)),)),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
    );
  }}