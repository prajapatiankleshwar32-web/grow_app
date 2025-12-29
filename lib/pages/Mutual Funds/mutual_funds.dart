import 'package:flutter/material.dart';
import 'package:grow_app/pages/Mutual%20Funds/mutual_dashboard.dart';
import 'package:grow_app/pages/Mutual%20Funds/mutual_explore_widget.dart';
import 'package:grow_app/pages/Mutual%20Funds/mutual_watchlist.dart';
import 'package:grow_app/pages/Mutual%20Funds/sip_page.dart';

class MutualFunds extends StatefulWidget {
  const MutualFunds({super.key});

  @override
  State<MutualFunds> createState() => _MutualFundsState();
}

class _MutualFundsState extends State<MutualFunds> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(
                  'https://resources.groww.in/web-assets/img/website-logo/groww-logo-270.webp',
                ),
              ),
              SizedBox(width: 5),
              Text(
                'Mutual Funds',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          actions: [
            Icon(Icons.search),
            SizedBox(width: 20),
            Icon(Icons.qr_code),
            SizedBox(width: 20),
            CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(
                'https://media.licdn.com/dms/image/v2/D5603AQFa5zjMkn8P_w/profile-displayphoto-scale_400_400/B56ZojNL.xJYAg-/0/1761527252577?e=1768435200&v=beta&t=g6QfwXprN-JFukz_rNtfwPatL-i-YjiKV9D-IRmOWd0',
              ),
            ),
            SizedBox(width: 20),
          ],
        ),
        body: Column(
          children: [
            TabBar(
              tabs: [
                Tab(child: Text('Explore')),
                Tab(child: Text('Dashboard')),
                Tab(child: Text('SIPs')),
                Tab(child: Text('Watchlist')),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  MutualExploreWidget(),
                  MutualDashboard(),
                  SipPage(),
                  MutualWatchlist(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
