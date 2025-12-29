import 'package:flutter/material.dart';
import 'package:grow_app/pages/footer_design.dart';

class FoexploreWidget extends StatefulWidget {
  const FoexploreWidget({super.key});

  @override
  State<FoexploreWidget> createState() => _FoexploreWidgetState();
}

class _FoexploreWidgetState extends State<FoexploreWidget> {
  bool isEquitySelected = false;
  bool isCommoditySelected = false;

  final List<Map<String, dynamic>> quity = [
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos/GIDXNIFTY.png',
      'title': 'NIFTY 50',
      'amount': '26,050.10',
      'percentage': '+92.05 (0.36 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos/GIDXNIFTYBANK.png',
      'title': 'BANKNIFTY Fut',
      'amount': '59,050.10',
      'percentage': '+92.05 (0.40 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos2/HDFCBANK.webp',
      'title': 'HDFC BANK',
      'amount': '26,050.10',
      'percentage': '+92.05 (0.29 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos2/INFY.webp',
      'title': 'NIFTY 50',
      'amount': '26,050.10',
      'percentage': '+92.05 (0.41 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos/GIDXNIFTY.png',
      'title': 'NIFTY 50',
      'amount': '26,050.10',
      'percentage': '+92.05 (0.49 %)',
    },
  ];

  final List<Map<String, dynamic>> topMovers = [
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos2/RVNL.webp',
      'title': 'Rail Vikas Nigam',
      'amount': '₹387.95',
      'percentage': '+42.25 (12.22%)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos/GIDXNIFTYBANK.png',
      'title': 'BANKNIFTY Fut',
      'amount': '59,050.10',
      'percentage': '+92.05 (0.40 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos2/HDFCBANK.webp',
      'title': 'HDFC BANK',
      'amount': '26,050.10',
      'percentage': '+92.05 (0.29 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos2/INFY.webp',
      'title': 'NIFTY 50',
      'amount': '26,050.10',
      'percentage': '+92.05 (0.41 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos/GIDXNIFTY.png',
      'title': 'NIFTY 50',
      'amount': '26,050.10',
      'percentage': '+92.05 (0.49 %)',
    },
  ];

  final List<Map<String, dynamic>> commodities = [
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos/CRUDEOIL.webp',
      'title': 'Crude Oil',
      'amount': '₹5,287',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos/GOLD.webp',
      'title': 'Gold',
      'amount': '₹1,39,311',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos/SILVER.webp',
      'title': 'Silver',
      'amount': '₹2,31,971',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos/COPPER.webp',
      'title': 'Copper',
      'amount': '₹1,263',
    },
  ];

  final List<Map<String, dynamic>> topTradeStocks = [
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos2/HDFCBANK.webp',
      'title': 'HDFCBANK 30 Dec Fut',
      'amount': '991.40',
      'percentage': '-5.80 (0.58 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos2/HDFCBANK.webp',
      'title': 'HDFCBANK 27 Jan Fut',
      'amount': '998.40',
      'percentage': '-5.30 (0.53 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos2/INFY.webp',
      'title': 'INFY 30 Dec Fut',
      'amount': '1,655.40',
      'percentage': '-4.80 (0.24 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos2/INFY.webp',
      'title': 'INFY 27 Jan Fut',
      'amount': '1,663.70',
      'percentage': '-6.80 (0.40 %)',
    },
  ];

  final List<Map<String, dynamic>> topTradeds = [
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos/SILVERM.webp',
      'title': 'Silver Mini 27 Feb Fut',
      'amount': '₹2,33,284.40',
      'percentage': '+8,970.80 (4.58 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos2/NBCC.webp',
      'title': 'NBCC (India)',
      'amount': '₹370.40',
      'percentage': '+11.30 (3.53 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos2/NBCC.webp',
      'title': 'NBCC (India)',
      'amount': '₹350.70',
      'percentage': '+11.80 (3.24 %)',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/stock-assets/logos/COPPER.webp',
      'title': 'INFY 27 Jan Fut',
      'amount': '₹1,265.70',
      'percentage': '+96.80 (7.40 %)',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                shadowColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Icon(Icons.chat_rounded),
                      SizedBox(width: 5),
                      Text(
                        'Scalper',
                        style: TextStyle(fontSize: 14, color: Colors.black),
                      ),
                      Spacer(),
                      Text(
                        '1-tap trading    >',
                        style: TextStyle(color: Colors.blue),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),

            Text(
              'Top Traded',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),

            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isEquitySelected = true;
                        isCommoditySelected = false;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: BorderSide(
                        color: isEquitySelected ? Colors.black : Colors.grey,
                        width: 2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      'Equity',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      isCommoditySelected = true;
                      isEquitySelected = false;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: BorderSide(
                      color: isCommoditySelected ? Colors.black : Colors.grey,
                      width: 2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Commodities',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              scrollDirection: Axis.vertical,
              itemCount: quity.length,
              itemBuilder: (context, index) {
                return foExplore(
                  image: quity[index]['image'],
                  title: quity[index]['title'],
                  amount: quity[index]['amount'],
                  percentage: quity[index]['percentage'],
                );
              },
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  'See More',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    '>',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),
            Divider(),
            SizedBox(height: 10),

            Text(
              'Top Movers',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Container(
                  width: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black),
                  ),
                  child: Text(textAlign: TextAlign.center, 'Gainer'),
                ),
                SizedBox(width: 10),
                Container(
                  width: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.black),
                  ),
                  child: Text(textAlign: TextAlign.center, 'Losers'),
                ),
                SizedBox(width: 10),
                Container(
                  width: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.black),
                  ),
                  child: Text(textAlign: TextAlign.center, '1 day ^'),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              children: [
                Text(
                  'Company',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
                Spacer(),
                Text(
                  '<> Market Price (1D %)',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
            SizedBox(height: 10),

            ListView.builder(
              itemCount: topMovers.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                return topMover(
                  image: topMovers[index]['image'],
                  title: topMovers[index]['title'],
                  amount: topMovers[index]['amount'],
                  percentage: topMovers[index]['percentage'],
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    'See more F&O stocks',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  Spacer(),
                  Text('>'),
                ],
              ),
            ),

            Divider(),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    'Commodities',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  SizedBox(width: 5),
                  Text(
                    '* Live',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.green,
                    ),
                  ),
                  Spacer(),
                  Text(
                    'View all',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 90,
                child: ListView.builder(
                  itemCount: commodities.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return commodity(
                      image: commodities[index]['image'],
                      title: commodities[index]['title'],
                      amount: commodities[index]['amount'],
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Top traded stock futures',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 20),
            GridView.builder(
              itemCount: 4,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.3,
              ),
              itemBuilder: (context, index) {
                return topTradedStock(
                  image: topTradeStocks[index]['image'],
                  title: topTradeStocks[index]['title'],
                  amount: topTradeStocks[index]['amount'],
                  percentage: topTradeStocks[index]['percentage'],
                );
              },
            ),
            SizedBox(height: 20),
            Text(
              'Top traded commodity futures',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 20),
            GridView.builder(
              itemCount: 4,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.3,
              ),
              itemBuilder: (context, index) {
                return topTraded(
                  image: topTradeds[index]['image'],
                  title: topTradeds[index]['title'],
                  amount: topTradeds[index]['amount'],
                  percentage: topTradeds[index]['percentage'],
                );
              },
            ),
            SizedBox(height: 20),
            FooterDesign(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Container topTraded({
    required String image,
    required String title,
    required String amount,
    required String percentage,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              child: Image.network(
                image,
                height: 30,
                width: 30,
                fit: BoxFit.cover,
              ),
            ),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            Spacer(),
            Text(
              amount,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            Text(
              percentage,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container topTradedStock({
    required String image,
    required String title,
    required String amount,
    required String percentage,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image,
                height: 30,
                width: 30,
                fit: BoxFit.cover,
              ),
            ),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            Spacer(),
            Text(
              amount,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            Text(
              percentage,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row commodity({
    required String image,
    required String title,
    required String amount,
  }) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.network(image, height: 30, width: 30, fit: BoxFit.cover),
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            Text(amount, style: TextStyle(color: Colors.grey)),
          ],
        ),
        SizedBox(width: 80),
      ],
    );
  }

  Column topMover({
    required String image,
    required String title,
    required String amount,
    required String percentage,
  }) {
    return Column(
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image,
                height: 30,
                width: 30,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 20),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  textAlign: TextAlign.right,
                  amount,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
                Text(
                  percentage,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 10),
        Divider(),
      ],
    );
  }

  Row foExplore({
    required String image,
    required String title,
    required String amount,
    required String percentage,
  }) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              image,
              height: 30,
              width: 30,
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(width: 20),

        Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              amount,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              percentage,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      radius: 20,
                      child: Icon(Icons.attach_file),
                    ),
                  ),
                ],
              ),
              Divider(),
            ],
          ),
        ),
      ],
    );
  }
}
