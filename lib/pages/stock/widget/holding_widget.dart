import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:grow_app/pages/footer_design.dart';

class HoldingWidget extends StatefulWidget {
  const HoldingWidget({super.key});

  @override
  State<HoldingWidget> createState() => _HoldingWidgetState();
}

class _HoldingWidgetState extends State<HoldingWidget> {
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
