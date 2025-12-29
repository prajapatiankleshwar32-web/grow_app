import 'package:flutter/material.dart';
import 'package:grow_app/pages/f&o/foexplore_widget.dart';
import 'package:grow_app/pages/f&o/order.dart';
import 'package:grow_app/pages/f&o/position.dart';
import 'package:grow_app/pages/f&o/watchlist.dart';

class FoPage extends StatefulWidget {
  const FoPage({super.key});

  @override
  State<FoPage> createState() => _FoPageState();
}

class _FoPageState extends State<FoPage> {
  final List<Map<String, dynamic>> nifty50s = [
    {
      'title': 'NIFTY 50',
      'amount': '26,142.10',
      'incdec': '-35.05',
      'percentage': '(0.13%)',
    },
    {
      'title': 'SENSEX',
      'amount': '85,408.70',
      'incdec': '-116.14',
      'percentage': '(0.14%)',
    },
    {
      'title': 'BANK NIFTY',
      'amount': '59,183.60',
      'incdec': '-115.95',
      'percentage': '(0.20%)',
    },
    {
      'title': 'India Vix',
      'amount': '9.19',
      'incdec': '-0.19',
      'percentage': '(2.03%)',
    },
    {
      'title': 'All Indices > ',
      'amount': 'Indian and Global',
      'incdec': '',
      'percentage': '',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0.5,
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
                'F&O',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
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
            SizedBox(
              height: 85,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  // physics: NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,

                  itemBuilder: (context, index) {
                    return nifty50(
                      title: nifty50s[index]['title'],
                      amount: nifty50s[index]['amount'],
                      incdec: nifty50s[index]['incdec'],
                      percentage: nifty50s[index]['percentage'],
                    );
                  },
                ),
              ),
            ),

            TabBar(
              isScrollable: true,
              tabs: [
                Tab(text: 'Explore'),
                Tab(text: 'Positions'),
                Tab(text: 'Orders'),
                Tab(text: 'All watchlists'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [FoexploreWidget(), Position(), Order(), Watchlist()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container nifty50({
    required String title,
    required String amount,
    required String incdec,
    required String percentage,
  }) {
    return Container(
      width: 150,
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black),
      ),

      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                Text(
                  amount,
                  style: TextStyle(color: Colors.black, fontSize: 10),
                ),
                SizedBox(width: 3),
                Text(incdec, style: TextStyle(color: Colors.red, fontSize: 10)),
                SizedBox(width: 3),
                Text(
                  percentage,
                  style: TextStyle(color: Colors.red, fontSize: 10),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
