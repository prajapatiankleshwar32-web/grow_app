import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:grow_app/pages/footer_design.dart';

class SipPage extends StatefulWidget {
  const SipPage({super.key});

  @override
  State<SipPage> createState() => _SipPageState();
}

class _SipPageState extends State<SipPage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Center(
            child: SvgPicture.asset(
              'images/sipempty.svg',
              height: 300,
              width: 200,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 20),
          Column(
            children: [
              Text(
                'No active SIPs',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 5),
              Text(
                'When you start an SIP, it will appear here',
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
