import 'package:flutter/material.dart';

class FooterDesign extends StatelessWidget {
  const FooterDesign({super.key});

  @override
  Widget build(BuildContext context) {
    return getFooter();
  }

  Container getFooter() {
    return Container(
      padding: EdgeInsets.all(18),
      child: Center(
        child: Column(
          children: [
            Text(
              textAlign: .center,
              'About Groww\n'
              'Groww Invest Tech Pvt. Ltd.\n'
              '(Formerly know as Nextbillion Technology Pvt. Ltd.)\n'
              'SEBI-Stock Broker - INZ000301838 | Member of NSE, BSE, MCX\n'
              'DP - IN-DP-417-2019',
              style: TextStyle(color: Colors.black, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
