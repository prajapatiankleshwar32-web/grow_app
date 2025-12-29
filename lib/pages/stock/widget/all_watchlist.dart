import 'package:flutter/material.dart';
import 'package:grow_app/pages/footer_design.dart';

class AllWatchlist extends StatefulWidget {
  const AllWatchlist({super.key});

  @override
  State<AllWatchlist> createState() => _AllWatchlistState();
}

class _AllWatchlistState extends State<AllWatchlist> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  '1 Watchlists',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Spacer(),
                Container(
                  width: 60,
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.black),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.push_pin, size: 14, color: Colors.black),
                      SizedBox(width: 5),
                      Text(
                        'Pin',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            FooterDesign(),
          ],
        ),
      ),
    );
  }
}
