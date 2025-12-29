import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grow_app/pages/footer_design.dart';
import 'package:grow_app/pages/loan/page1_details.dart';
import 'package:grow_app/pages/loan/page2_details.dart';

class LoanPage extends StatefulWidget {
  const LoanPage({super.key});

  @override
  State<LoanPage> createState() => _LoanPageState();
}

class _LoanPageState extends State<LoanPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.5,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(
                  'https://resources.groww.in/web-assets/img/website-logo/groww-logo-270.webp',
                ),
              ),
            ),
            SizedBox(width: 5),
            Text(
              'UPI',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        actions: [
          Icon(Icons.search),
          SizedBox(width: 20),
          Icon(Icons.qr_code),
          SizedBox(width: 20),
          CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage(
              'https://media.licdn.com/dms/image/v2/D5603AQFa5zjMkn8P_w/profile-displayphoto-scale_400_400/B56ZojNL.xJYAg-/0/1761527252577?e=1768435200&v=beta&t=g6QfwXprN-JFukz_rNtfwPatL-i-YjiKV9D-IRmOWd0',
            ),
          ),
          SizedBox(width: 20),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: ListView(
          children: [
            InkWell(
              child: loanContainer(
                title: 'Personal loan',
                subtitle: 'Hassle-free money in your bank account',
                available: 'Available upto',
                amount: '₹33,800',
                image: 'images/highreturn.svg',
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page1Details()),
                );
              },
            ),
            SizedBox(height: 15),
            InkWell(
              child: loanContainer(
                title: 'Loan against Mutual Funds',
                subtitle: 'Starting @ 10.49% p.a',
                available: 'Available loan limit',
                amount: '₹15,00,00,000',
                image: 'images/largecap.svg',
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page2Details()),
                );
              },
            ),
            SizedBox(height: 180),
            FooterDesign(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget loanContainer({
    required String title,
    required String subtitle,
    required String available,
    required String amount,
    required String image,
  }) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                    Spacer(),
                    Text('>', style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                ),
              ],
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      available,
                      style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                    ),
                    Text(
                      amount,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              SvgPicture.asset(image, height: 90, width: 40),
            ],
          ),
        ],
      ),
    );
  }
}
