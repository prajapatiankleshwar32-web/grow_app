import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grow_app/pages/footer_design.dart';

class Order extends StatefulWidget {
  const Order({super.key});

  @override
  State<Order> createState() => _OrderState();
}

class _OrderState extends State<Order> {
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
          Column(
            children: [
              Text(
                'You have no open orders',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 5),
              Text(
                'All Orders',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.blue,
                ),
              ),
            ],
          ),

          SizedBox(height: 30),
          FooterDesign(),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
