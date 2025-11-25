import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/invest.dart';
import 'package:my_first_app/main.dart';

class AdminPage extends StatefulWidget {
  @override
  _AdminPageState createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  TextEditingController _date = TextEditingController();
  TextEditingController _controller = TextEditingController();
  int _selectedIndex = 0;
  bool isDeleted = false;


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
              'Admin Dashboard',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            Icon(Icons.filter_alt)
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelStyle: TextStyle(
            fontSize: 15, // Adjust font size as needed
            fontWeight: FontWeight.bold, // Adjust font weight as needed
            color: Color(0xFF0F8B87), // Adjust text color as needed
          ),
          tabs: [
            Tab(text: 'Dashboard'),
            Tab(text: 'User View'),
            Tab(text: 'Watchlist'),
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
          // Content of Tab 1
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(

                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xFFEBF8F7),
                    borderRadius: BorderRadius.circular(25)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Container(

                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text('Today’s View',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 17,color: Color(0xFF082431)),),
                            ],
                          ),
                          SizedBox(height: 13,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Overall Customer',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF082431)),),
                              Text('Total Comission',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF082431)),)
                            ],
                          ),
                          SizedBox(height: 2,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('12',style: TextStyle(fontWeight: FontWeight.w400,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF676B6C)),),
                              Text('2340.00',style: TextStyle(fontWeight: FontWeight.w400,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF676B6C)),)
                            ],
                          ),
                          SizedBox(height: 10,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Subscription Active',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF082431)),),
                              Text('Total Payment',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF082431)),)
                            ],
                          ),
                          SizedBox(height: 2,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('23',style: TextStyle(fontWeight: FontWeight.w400,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF676B6C)),),
                              Text('103450.00',style: TextStyle(fontWeight: FontWeight.w400,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF676B6C)),)
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
               SizedBox(height: 15,),
               Container(
                 width: double.infinity,
                 child: Padding(
                   padding: const EdgeInsets.all(5),
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       Text('Client Id',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 17,color: Color(0xFF082431)),),
                       SizedBox(
                         height: 34,
                         width: MediaQuery.of(context).size.width * 0.5, // Set the desired width
                         child: OutlinedButton(onPressed: (){},
                             style: OutlinedButton.styleFrom(
                               shape: RoundedRectangleBorder(
                                 borderRadius: BorderRadius.circular(10),
                               ),
                             ),
                             child: Text('Select',style: TextStyle(color: Color(0xFF0BB0AB)),)),
                       )
                     ],
                   ),
                 ),
               ),
                SizedBox(height: 15,),
                Container(

                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Color(0xFFFCF9F9),
                      borderRadius: BorderRadius.circular(25)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Container(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text('Overall View',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 17,color: Color(0xFF082431)),),
                            ],
                          ),
                          SizedBox(height: 13,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Overall Customer',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF082431)),),
                              Text('Total Comission',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF082431)),)
                            ],
                          ),
                          SizedBox(height: 2,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('12',style: TextStyle(fontWeight: FontWeight.w400,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF676B6C)),),
                              Text('2340.00',style: TextStyle(fontWeight: FontWeight.w400,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF676B6C)),)
                            ],
                          ),
                          SizedBox(height: 10,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Subscription Active',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF082431)),),
                              Text('Total Payment',style: TextStyle(fontWeight: FontWeight.w500,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF082431)),)
                            ],
                          ),
                          SizedBox(height: 2,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('23',style: TextStyle(fontWeight: FontWeight.w400,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF676B6C)),),
                              Text('103450.00',style: TextStyle(fontWeight: FontWeight.w400,fontFamily: 'Poppins',fontSize: 13,color: Color(0xFF676B6C)),)
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              ],
            ),
          ),
          // Content of Tab 2
          SingleChildScrollView(
                  child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Container(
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
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: Container(

                                    child: TextField(
                                    decoration: InputDecoration(
                                    hintText: 'NA',
                                    hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                    filled: true,
                                    fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                    border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: BorderSide.none
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                        borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                    // Set the border color when the field is focused
                                    ),
                                    contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                    ),
                                    ),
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
                                  mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                Text('Buying Price',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: TextField(
                                  decoration: InputDecoration(
                                  hintText: 'NA',
                                  hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                  filled: true,
                                    fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                  border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide.none
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                      borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                  // Set the border color when the field is focused
                                  ),
                                  contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                  ),
                                  ),
                                ),

                                ],
                                ),
                                ),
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
                                    Text('Quantity',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: Container(

                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: 'NA',
                                        hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                        filled: true,
                                        fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide.none
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                          // Set the border color when the field is focused
                                        ),
                                        contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                      ),
                                    ),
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
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text('Buying Price',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: 'NA',
                                      hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                      filled: true,
                                      fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                      border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide.none
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                        // Set the border color when the field is focused
                                      ),
                                      contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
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
                                    Text('Quantity',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: Container(

                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: 'NA',
                                        hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                        filled: true,
                                        fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide.none
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                          // Set the border color when the field is focused
                                        ),
                                        contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                      ),
                                    ),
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
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text('Buying Price',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: 'NA',
                                      hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                      filled: true,
                                      fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                      border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide.none
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                        // Set the border color when the field is focused
                                      ),
                                      contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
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
                                    Text('Quantity',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: Container(

                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: 'NA',
                                        hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                        filled: true,
                                        fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide.none
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                          // Set the border color when the field is focused
                                        ),
                                        contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                      ),
                                    ),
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
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text('Buying Price',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: 'NA',
                                      hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                      filled: true,
                                      fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                      border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide.none
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                        // Set the border color when the field is focused
                                      ),
                                      contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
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
                                    Text('Quantity',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: Container(

                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: 'NA',
                                        hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                        filled: true,
                                        fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide.none
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                          // Set the border color when the field is focused
                                        ),
                                        contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                      ),
                                    ),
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
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text('Buying Price',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: 'NA',
                                      hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                      filled: true,
                                      fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                      border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide.none
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                        // Set the border color when the field is focused
                                      ),
                                      contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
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
                                    Text('Quantity',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: Container(

                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: 'NA',
                                        hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                        filled: true,
                                        fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide.none
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                          // Set the border color when the field is focused
                                        ),
                                        contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                      ),
                                    ),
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
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text('Buying Price',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: 'NA',
                                      hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                      filled: true,
                                      fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                      border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide.none
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                        // Set the border color when the field is focused
                                      ),
                                      contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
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
                                    Text('Quantity',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: Container(

                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: 'NA',
                                        hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                        filled: true,
                                        fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide.none
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                          // Set the border color when the field is focused
                                        ),
                                        contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                      ),
                                    ),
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
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text('Buying Price',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: 'NA',
                                      hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                      filled: true,
                                      fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                      border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide.none
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                        // Set the border color when the field is focused
                                      ),
                                      contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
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
                                    Text('Quantity',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: Container(

                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: 'NA',
                                        hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                        filled: true,
                                        fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide.none
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                          // Set the border color when the field is focused
                                        ),
                                        contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                      ),
                                    ),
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
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text('Buying Price',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF4E4E54)),)
                                  ],
                                ),
                                SizedBox(height: 10,),
                                SizedBox(
                                  height: 38,
                                  width: 170,
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: 'NA',
                                      hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                      filled: true,
                                      fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                                      border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide.none
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide(color: Colors.black.withOpacity(0.1))
                                        // Set the border color when the field is focused
                                      ),
                                      contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ],
                      ),

                    ]
                    ),
                  )
                  )
          ),
          // Content of Tab 3
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 25,right: 25,top: 10),
              child: Container(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Select Watchlist',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w600,fontSize: 15,color: Color(0xff272A30)),),
                        Row(
                          children: [
                            Text('Sanket',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w600,fontSize: 15,color: Color(0xff818197)),),
                            GestureDetector(
                              onTap: (){
                                showModalBottomSheet(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return SizedBox(
                                        height: 300,
                                        child: Column(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(top: 20,left: 25),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text('+',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.indigo),),
                                                  SizedBox(width: 10,),
                                                  Text('Create new watchlist',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.indigo),)
                                                ],
                                              ),
                                            ),
                                            SizedBox(height: 5,),
                                            Divider(),
                                            Padding(
                                              padding: const EdgeInsets.only(left: 30),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text('Sam',style: TextStyle(fontSize: 16),),
                                                  Padding(
                                                    padding: const EdgeInsets.only(right: 30),
                                                    child: Row(
                                                      children: [
                                                        Icon(Icons.edit,size: 18,color: Color(0xff818197).withOpacity(0.8)),
                                                        SizedBox(width: 30,),
                                                        GestureDetector(
                                                          onTap: (){
                                                            setState(() {

                                                            });
                                                          },
                                                            child: Icon(Icons.delete,size: 18,color: Color(0xff818197).withOpacity(0.8))),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        )
                                    );
                                  },);
                              },
                                child: Icon(Icons.arrow_drop_down_outlined))
                          ],
                        )
                      ],
                    ),
                    SizedBox(height: 10,),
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
        ],
      ),
    );
  }
}
