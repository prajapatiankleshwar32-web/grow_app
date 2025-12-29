import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grow_app/pages/footer_design.dart';

class GrowwUpi extends StatefulWidget {
  const GrowwUpi({super.key});

  @override
  State<GrowwUpi> createState() => _GrowwUpiState();
}

class _GrowwUpiState extends State<GrowwUpi> {
  final List<Map<String, dynamic>> upiActivate = [
    {'image': 'images/bhim.svg', 'title': 'Activate UPI Lite'},
    {'image': 'images/qrcode.svg', 'title': 'Scan QR code'},
    {'image': 'images/person.svg', 'title': 'Pay anyone'},
    {'image': 'images/wallet.svg', 'title': 'Check balance'},
  ];

  final List<Map<String, dynamic>> upiOptions = [
    {'icon': Icons.account_balance, 'title': "Bank Transfer"},
    {'icon': Icons.compare_arrows, 'title': "Self Transfer"},
    {'icon': Icons.loop, 'title': "UPI Autopay"},
    {'icon': Icons.access_time, 'title': "My UPI transaction history"},
    {'icon': Icons.settings, 'title': "UPI Settings"},
  ];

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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  upiPayment(
                    image: upiActivate[0]['image'],
                    title: upiActivate[0]['title'],
                  ),
                  upiPayment(
                    image: upiActivate[1]['image'],
                    title: upiActivate[1]['title'],
                  ),
                  upiPayment(
                    image: upiActivate[2]['image'],
                    title: upiActivate[2]['title'],
                  ),
                  upiPayment(
                    image: upiActivate[3]['image'],
                    title: upiActivate[3]['title'],
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    'UPI Requests',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  padding: const EdgeInsets.all(18.0),
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Center(
                    child: Column(
                      children: [
                        SvgPicture.asset(
                          'images/telescope.svg',
                          height: 80,
                          width: 60,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'No pending IPO/UPI Requests',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    'UPI Options',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                child: ListView.separated(
                  itemCount: upiOptions.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) =>
                      Divider(color: Colors.transparent),
                  itemBuilder: (context, index) {
                    return upiOption(
                      icon: upiOptions[index]['icon'],
                      title: upiOptions[index]['title'],
                    );
                  },
                ),
              ),
              SizedBox(height: 40),
              FooterDesign(),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Column upiOption({required IconData icon, required String title}) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(40),
              ),
              child: CircleAvatar(
                radius: 20,
                child: Icon(icon),
                backgroundColor: Colors.white,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey, width: 1),
                  ),
                ),
                child: Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
      ],
    );
  }

  Column upiPayment({required String image, required String title}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(18.0),
          child: Container(
            height: 50,
            width: 50,
            padding: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: Colors.grey),
              color: const Color.fromARGB(255, 240, 235, 235),
            ),
            child: SvgPicture.asset(
              image,
              height: 10,
              width: 10,
              fit: BoxFit.contain,
            ),
          ),
        ),
        Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        ),
      ],
    );
  }
}
