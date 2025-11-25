import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/main.dart';
import 'package:url_launcher/url_launcher.dart';

class TutorialPage extends StatefulWidget {
  @override
  _TutorialPageState createState() => _TutorialPageState();
}

class _TutorialPageState extends State<TutorialPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    // Initialize TabController with the length of tabs
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    // Dispose the TabController when the widget is disposed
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
              'Tutorials',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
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
            Tab(text: 'All'),
            Tab(text: 'App usage'),
            Tab(text: 'Trading'),
          ],
          indicator: BoxDecoration(
            border: Border(
              bottom: BorderSide(width: 3,color: Color(0xFF0F8B87)), // Adjust thickness and color as needed
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController, // Assign the TabController
        children: [
          // Content for Tab 1
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset('assets/Image/new.png',height: 33,width: 33,),
                      SizedBox(width: 8,),
                      Expanded(child: Text('How to Subscribe and deploy strategy from marketplace'))
                    ],
                  ),
                ),
                SizedBox(height: 15,),
                GestureDetector(
                  onTap: (){},
                    child: Image.asset('assets/Image/yt.png')),
                SizedBox(height: 10,),
                Divider(),
                Container(
                  width: double.infinity,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset('assets/Image/new.png',height: 33,width: 33,),
                      SizedBox(width: 8,),
                      Expanded(child: Text('What are the best techniques to be profitable trader.'))
                    ],
                  ),
                ),
                SizedBox(height: 15,),
                Image.asset('assets/Image/yt.png'),
                SizedBox(height: 10,),
                Divider(),
              ],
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