import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grow_app/pages/footer_design.dart';

class Position extends StatefulWidget {
  const Position({super.key});

  @override
  State<Position> createState() => _PositionState();
}

class _PositionState extends State<Position> {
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
            'You have no Holding',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          SizedBox(height: 30),
          FooterDesign(),
        ],
      ),
    );
  }
}
