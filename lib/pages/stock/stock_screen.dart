import 'package:flutter/material.dart';
import 'package:grow_app/pages/footer_design.dart';
import 'package:grow_app/pages/stock/widget/all_watchlist.dart';
import 'package:grow_app/pages/stock/widget/explore_widget.dart';
import 'package:grow_app/pages/stock/widget/holding_widget.dart';
import 'package:grow_app/pages/stock/widget/mywatchlist_widget.dart';
import 'package:grow_app/pages/stock/widget/order_widget.dart';
import 'package:grow_app/pages/stock/widget/position_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> niftyApp = [
    {
      'title': 'NIFTY',
      'amount': '26,164.70',
      'incdec': '-27.95',
      'niftypercentage': '(0.09%)',
    },
    {
      'title': 'SENSEX',
      'amount': '85,458.70',
      'incdec': '-67.95',
      'niftypercentage': '(0.08%)',
    },
    {
      'title': 'BANK NIFTY',
      'amount': '59,216.15',
      'incdec': '-81.95',
      'niftypercentage': '(0.13%)',
    },
    {
      'title': 'All Indices >',
      'amount': 'Indian and Global',
      'incdec': '',
      'niftypercentage': '',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              CircleAvatar(
                radius: 20,
                child: Image.network(
                  'https://resources.groww.in/web-assets/img/website-logo/story_default_none_viewed_light.png',
                ),
              ),
              SizedBox(width: 10),
              Text('Stocks', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),

          actions: [
            Icon(Icons.search),
            SizedBox(width: 10),
            Icon(Icons.qr_code),
            SizedBox(width: 15),
            CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(
                'https://media.licdn.com/dms/image/v2/D5603AQFa5zjMkn8P_w/profile-displayphoto-scale_400_400/B56ZojNL.xJYAg-/0/1761527252577?e=1768435200&v=beta&t=g6QfwXprN-JFukz_rNtfwPatL-i-YjiKV9D-IRmOWd0',
              ),
            ),
            SizedBox(width: 20),
          ],

          bottom: PreferredSize(
            preferredSize: Size.fromHeight(120),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  SizedBox(
                    height: 65,
                    child: Padding(
                      padding: const EdgeInsets.all(3.0),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: niftyApp.length,
                        // physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return niftyAppBar(
                            title: niftyApp[index]['title'],
                            amount: niftyApp[index]['amount'],
                            incdec: niftyApp[index]['incdec'],
                            percentage: niftyApp[index]['niftypercentage'],
                          );
                        },
                      ),
                    ),
                  ),
                  TabBar(
                    isScrollable: true,
                    tabs: [
                      Tab(text: 'Explore'),
                      Tab(text: 'Holdings'),
                      Tab(text: 'Positions'),
                      Tab(text: 'Orders'),
                      Tab(text: 'My Watchlist'),
                      Tab(text: 'All Watchlist'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),

        body: TabBarView(
          children: [
            ExploreWidget(),
            HoldingWidget(),
            PositionWidget(),
            OrderWidget(),
            MywatchlistWidget(),
            AllWatchlist(),
            FooterDesign(),
          ],
        ),
      ),
    );
  }

  Padding niftyAppBar({
    required String title,
    required String amount,
    required String incdec,
    required String percentage,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: Container(
        width: 170,
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.black),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),

            Row(
              children: [
                Text(amount, style: TextStyle(fontSize: 12)),
                SizedBox(width: 3),
                Text(incdec, style: TextStyle(fontSize: 12, color: Colors.red)),
                SizedBox(width: 3),
                Text(
                  percentage,
                  style: TextStyle(fontSize: 12, color: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
