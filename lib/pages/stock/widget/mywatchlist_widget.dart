import 'package:flutter/material.dart';
import 'package:grow_app/pages/footer_design.dart';

class MywatchlistWidget extends StatefulWidget {
  const MywatchlistWidget({super.key});

  @override
  State<MywatchlistWidget> createState() => _MywatchlistWidgetState();
}

class _MywatchlistWidgetState extends State<MywatchlistWidget> {
  final List<Map<String, dynamic>> stocks = [
    {
      'title': 'Tata Steel',
      'subtitle': 'NSE',
      'amount': '₹170.07',
      'incdec': '-0.83 (0.49 %)',
    },
    {
      'title': 'ITC',
      'subtitle': 'NSE',
      'amount': '₹406.60',
      'incdec': '-0.75 (0.18 %)',
    },
    {
      'title': 'Wipro',
      'subtitle': 'NSE',
      'amount': '₹268.07',
      'incdec': '-0.83 (1.23 %)',
    },
    {
      'title': 'NHPC',
      'subtitle': 'NSE',
      'amount': '₹77.81',
      'incdec': '-0.83 (0.54 %)',
    },
    {
      'title': 'Ethernal (Zomato)',
      'subtitle': 'NSE',
      'amount': '₹248.07',
      'incdec': '-0.13 (0.90 %)',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '5 Stocks',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Icon(Icons.add_card),
                SizedBox(width: 15),
                Icon(Icons.edit_document),
                SizedBox(width: 20),
              ],
            ),

            SizedBox(height: 10),

            Row(
              children: [
                Text(
                  'Sort',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
                SizedBox(width: 5),
                Icon(Icons.list, size: 16),
                Spacer(),
                Text(
                  '< > Mkt price / 1D',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),

            SizedBox(height: 15),

            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: stocks.length,
                      itemBuilder: (context, index) {
                        return stockDetails(
                          title: stocks[index]['title'],
                          subTitle: stocks[index]['subtitle'],
                          amount: stocks[index]['amount'],
                          incdec: stocks[index]['incdec'],
                        );
                      },
                      separatorBuilder: (context, index) {
                        return Divider(
                          thickness: 0.5,
                          color: Colors.grey.shade300,
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 30),
                  FooterDesign(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding stockDetails({
    required String title,
    required String subTitle,
    required String amount,
    required String incdec,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              Text(
                subTitle,
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount, style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Icon(Icons.trending_down, color: Colors.red, size: 14),
                  SizedBox(width: 4),
                  Text(
                    incdec,
                    style: TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
