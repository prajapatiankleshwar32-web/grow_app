import 'package:flutter/material.dart';

class Equity extends StatefulWidget {
  const Equity({super.key});

  @override
  State<Equity> createState() => _EquityState();
}

class _EquityState extends State<Equity> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Row(
            children: [
              Image.network(
                'https://assets-netstorage.groww.in/stock-assets/logos/GIDXNIFTY.png',
                height: 20,
                width: 20,
                fit: BoxFit.cover,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
