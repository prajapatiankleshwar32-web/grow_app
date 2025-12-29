import 'package:flutter/material.dart';
import 'package:grow_app/pages/Mutual%20Funds/mutual_funds.dart';
import 'package:grow_app/pages/f&o/fo_page.dart';
import 'package:grow_app/pages/loan/loan_page.dart';
import 'package:grow_app/pages/stock/stock_screen.dart';
import 'package:grow_app/pages/upi/groww_upi.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black54,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Stock'),
          BottomNavigationBarItem(icon: Icon(Icons.trending_up), label: 'F&O'),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance),
            label: 'Mutual Funds',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: 'UPI'),
          BottomNavigationBarItem(icon: Icon(Icons.payment), label: 'Loans'),
        ],
      ),
      body: IndexedStack(
        index: currentIndex,
        children: [
          HomeScreen(),
          FoPage(),
          MutualFunds(),
          GrowwUpi(),
          LoanPage(),
        ],
      ),
    );
  }
}
