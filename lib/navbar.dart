import 'package:flutter/material.dart';

class MyNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: (){},
        child: Icon(Icons.add),
        elevation: 1,
        mini: true,
      ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed, // Ensure all items are always visible
          showSelectedLabels: true, // Show labels for selected items
          showUnselectedLabels: true, // Show labels for unselected items
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Image.asset('assets/Image/Homes.png', width: 24, height: 24), // Example image asset
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Image.asset('assets/Image/Watchlists.png', width: 24, height: 24), // Example image asset
              label: 'Watchlist',
            ),
            BottomNavigationBarItem(
              icon: Image.asset('assets/Image/trade.png', width: 24, height: 24), // Example image asset
              label: 'Trade',
            ),
            BottomNavigationBarItem(
              icon: Image.asset('assets/Image/graph_1.png', width: 24, height: 24), // Example image asset
              label: 'Portfolio',
            ),
            BottomNavigationBarItem(
              icon: Image.asset('assets/Image/setting.png', width: 24, height: 24), // Example image asset
              label: 'Setting',
            ),
          ],
        )
    );
  }
}