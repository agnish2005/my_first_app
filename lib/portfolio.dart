import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/main.dart';

class PortfolioPage extends StatefulWidget {
  @override
  _PortfolioPageState createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  TextEditingController _controller = TextEditingController();
  bool isPaperPressed = false;
  bool isLivePressed = false;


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
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => MyHomePage(title: 'Flutter container')
                    )
                );
              },
              child: Image.asset(
                'assets/Image/boy_logo_1.png',
                width: 35,
                height: 35,
              ),
            ),
            Spacer(),
            Text(
              'Sanket’s Portfolio',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            GestureDetector(
              onTap: (){
                showModalBottomSheet(
                  context: context,
                  builder: (BuildContext context) {
                    return SizedBox(
                        height: 230,
                        child: Padding(
                          padding: const EdgeInsets.all(25),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  GestureDetector(
                                      onTap:(){
                                        Navigator.pop(context);
                                      },
                                      child: Icon(Icons.close))
                                ],
                              ),
                              SizedBox(height: 10,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Filter',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,fontFamily: 'Poppins',color: Colors.black),),
                                  Text('Clear',style: TextStyle(color: Colors.blue),),
                                ],
                              ),
                              SizedBox(height: 10,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('Trade Type',style: TextStyle(fontWeight: FontWeight.w500),),
                                ],
                              ),
                              SizedBox(height: 10,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  OutlinedButton(onPressed: (){},
                                      style: OutlinedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        fixedSize: Size((MediaQuery.of(context).size.width-50)*0.48,20),
                                        backgroundColor: Color(0xFFEBF8F7),

                                      ),
                                      child: Text('Paper',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 12,color: Color(0xFF272A30)),)),
                                  OutlinedButton(onPressed: (){},

                                      style: OutlinedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),

                                        ),
                                        fixedSize: Size((MediaQuery.of(context).size.width-50)*0.48,20),
                                        backgroundColor: Color(0xFFEBF8F7),

                                      ),
                                      child: Text('Live',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 12,color: Color(0xFF272A30)),))
                                ],
                              ),

                            ],
                          ),
                        )
                    );
                  },);
              },
                child: Icon(Icons.filter_alt))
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
            Tab(text: 'Position'),
            Tab(text: 'Close Order'),
            Tab(text: 'Trade Details')
          ],
          indicator: BoxDecoration(
            border: Border(
              bottom: BorderSide(width: 3,color: Color(0xFF0BB0AB)), // Adjust thickness and color as needed
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController, // Assign the TabController
        children: [
          // Content for Tab 1
         Padding(
           padding: const EdgeInsets.all(25),
           child: Container(
             width: double.infinity,
             
             child: SingleChildScrollView(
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
                       fillColor: Color(0xFFF5F5F5), // Set the background color
                       contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                     ),
                     onChanged: (value) {
                       // Implement search functionality here
                     },
                   ),
                   SizedBox(height: 20,),
                   Container(
                     child: Column(
                       children: [
               
                         Column(
                           children: [
                         Row(
                           children: [
                             Image.asset('assets/Image/bt.png',height: 18,width: 18,),
                             SizedBox(width: 5,),
                             Text('BANKNIFTY27JUL45600CE',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                           ],
                         ),
                         SizedBox(height: 10,),
                         Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Text('Unrealized PNL(USDT)',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xFF818197)),),
                                 Text('-0.089',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFFD94C61)),)
                               ],
                             ),
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.end,
                               children: [
                                 Text('ROI',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xFF818197)),),
                                 Text('-3.67%',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFFD94C61)),)
                               ],
                             ),
                           ],
                         ),
                         SizedBox(height: 10,),
                         Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Text('Size (USDT)',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xFF818197)),),
                                 Text('-0.089',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                               ],
                             ),
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.center,
                               children: [
                                 Text('Mark Price',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xFF818197)),),
                                 Text('-3.67%',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                               ],
                             ),
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.end,
                               children: [
                                 Text('Entry Price',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xFF818197)),),
                                 Text('-3.67%',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                               ],
                             ),
                           ],
                         ),
                         SizedBox(height: 10,),
                         Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             Text('Entry date',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF818197)),),
                             Text('2023-12-01 01:36:40',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                           ],
                         ),
                         SizedBox(height: 10,),
                         Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             OutlinedButton(onPressed: (){},
                                 style: OutlinedButton.styleFrom(
                                   shape: RoundedRectangleBorder(
                                     borderRadius: BorderRadius.circular(10),
                                   ),
                                     fixedSize: Size((MediaQuery.of(context).size.width-50)*0.48,20),
                                   backgroundColor: Color(0xFFEBF8F7),
                                   side: BorderSide.none,
                                 ),
                                 child: Text('Stop Profit & Loss',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 12,color: Color(0xFF272A30)),)),
                             OutlinedButton(onPressed: (){},
                                 style: OutlinedButton.styleFrom(
                                     shape: RoundedRectangleBorder(
                                       borderRadius: BorderRadius.circular(10),
               
                                     ),
                                     fixedSize: Size((MediaQuery.of(context).size.width-50)*0.48,20),
                                   backgroundColor: Color(0xFFEBF8F7),
                                   side: BorderSide.none,
                                 ),
                                 child: Text('Close Position',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 12,color: Color(0xFF272A30)),))
                           ],
                         ),
                         SizedBox(height: 10,),
                         Divider(),]),
                         SizedBox(height: 10,),
                         Column(
                             children: [
                               Row(
                                 children: [
                                   Image.asset('assets/Image/bt.png',height: 18,width: 18,),
                                   SizedBox(width: 5,),
                                   Text('BANKNIFTY27JUL45600CE',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                                 ],
                               ),
                               SizedBox(height: 10,),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   Column(
                                     crossAxisAlignment: CrossAxisAlignment.start,
                                     children: [
                                       Text('Unrealized PNL(USDT)',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xFF818197)),),
                                       Text('-0.089',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFFD94C61)),)
                                     ],
                                   ),
                                   Column(
                                     crossAxisAlignment: CrossAxisAlignment.end,
                                     children: [
                                       Text('ROI',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xFF818197)),),
                                       Text('-3.67%',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFFD94C61)),)
                                     ],
                                   ),
                                 ],
                               ),
                               SizedBox(height: 10,),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   Column(
                                     crossAxisAlignment: CrossAxisAlignment.start,
                                     children: [
                                       Text('Size (USDT)',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xFF818197)),),
                                       Text('-0.089',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                                     ],
                                   ),
                                   Column(
                                     crossAxisAlignment: CrossAxisAlignment.center,
                                     children: [
                                       Text('Mark Price',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xFF818197)),),
                                       Text('-3.67%',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                                     ],
                                   ),
                                   Column(
                                     crossAxisAlignment: CrossAxisAlignment.end,
                                     children: [
                                       Text('Entry Price',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xFF818197)),),
                                       Text('-3.67%',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                                     ],
                                   ),
                                 ],
                               ),
                               SizedBox(height: 10,),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   Text('Entry date',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF818197)),),
                                   Text('2023-12-01 01:36:40',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600,fontFamily: 'Poppins',color: Color(0xFF272A30)),)
                                 ],
                               ),
                               SizedBox(height: 10,),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   OutlinedButton(onPressed: (){},
                                       style: OutlinedButton.styleFrom(
                                         shape: RoundedRectangleBorder(
                                           borderRadius: BorderRadius.circular(10),
                                         ),
                                         fixedSize: Size((MediaQuery.of(context).size.width-50)*0.48,20),
                                         backgroundColor: Color(0xFFEBF8F7),
                                         side: BorderSide.none,
                                       ),
                                       child: Text('Stop Profit & Loss',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 12,color: Color(0xFF272A30)),)),
                                   OutlinedButton(onPressed: (){},
                                       style: OutlinedButton.styleFrom(
                                         shape: RoundedRectangleBorder(
                                           borderRadius: BorderRadius.circular(10),
               
                                         ),
                                         fixedSize: Size((MediaQuery.of(context).size.width-50)*0.48,20),
                                         backgroundColor: Color(0xFFEBF8F7),
                                         side: BorderSide.none,
                                       ),
                                       child: Text('Close Position',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 12,color: Color(0xFF272A30)),))
                                 ],
                               ),
                               SizedBox(height: 10,),
                               Divider(),])
               
                       ],
                     ),
                   ),
                 ],
               ),
             ),
           ),
         ),
          // Content for Tab 2
          Center(
            child: Text('Content for Tab 2'),
          ),
          // Content for Tab 3
          Center(
            child: Text('Content for Tab 3'),
          ),
        ],
      ),
    );
  }
}