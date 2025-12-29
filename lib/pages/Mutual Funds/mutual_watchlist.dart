import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grow_app/pages/footer_design.dart';

class MutualWatchlist extends StatefulWidget {
  const MutualWatchlist({super.key});

  @override
  State<MutualWatchlist> createState() => _MutualWatchlistState();
}

class _MutualWatchlistState extends State<MutualWatchlist> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Center(
            child: SvgPicture.asset(
              'images/holding.svg',
              height: 300,
              width: 200,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'You have no Watchlist',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          SizedBox(height: 30),
          FooterDesign(),
          SizedBox(height: 30),
        ],
      ),
    );
    
  }
}
