import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grow_app/pages/footer_design.dart';

class Page2Details extends StatefulWidget {
  const Page2Details({super.key});

  @override
  State<Page2Details> createState() => _Page2DetailsState();
}

class _Page2DetailsState extends State<Page2Details> {
  bool isChecked = false;

  final List<Map<String, dynamic>> howItWorks = [
    {'icon': Icons.store, 'text': 'Fetch your MFs to select your loan limit'},
    {
      'icon': Icons.local_offer_outlined,
      'text': 'Complete KYC and pledge MFs as Security',
    },
    {'icon': Icons.person, 'text': 'Withdraw any amount, up to limit'},
    {'icon': Icons.store, 'text': 'Pay interest on what due, repay anytime'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              'Loan against Mutual Funds',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 30),
            Text(
              'LOAN UP TO',
              style: TextStyle(fontSize: 12, color: Colors.blueGrey),
            ),
            Text(
              '₹15,00,00,000',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 25,
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Container(
                padding: const EdgeInsets.all(10.0),
                height: 190,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey),
                ),
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        'Money against your funds',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    Text(
                      textAlign: TextAlign.center,
                      'Use your Mutual Fund holdings to unlock a flexible Credit \n line in minutes',
                      style: TextStyle(color: Colors.blueGrey, fontSize: 14),
                    ),
                    SizedBox(height: 25),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Center(
                            child: Column(
                              children: [
                                SvgPicture.asset(
                                  'images/largecap.svg',
                                  height: 40,
                                  width: 40,
                                  fit: BoxFit.contain,
                                ),
                                Text(
                                  textAlign: TextAlign.center,
                                  'No charges till\n you borrow',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          //  Spacer(),
                          Column(
                            children: [
                              SvgPicture.asset(
                                'images/midcap.svg',
                                height: 40,
                                width: 40,
                                fit: BoxFit.contain,
                              ),
                              Text(
                                textAlign: TextAlign.center,
                                'Pay interest for \n what you use',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),

                          Column(
                            children: [
                              SvgPicture.asset(
                                'images/smallcap.svg',
                                height: 40,
                                width: 40,
                                fit: BoxFit.contain,
                              ),
                              Text(
                                textAlign: TextAlign.center,
                                'Grow your funds\n with market',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Container(
                height: 300,
                width: double.infinity,
                padding: const EdgeInsets.all(18.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'How it works',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Expanded(
                      child: Container(
                        height: double.maxFinite,
                        child: Stack(
                          children: [
                            Row(
                              children: [
                                SizedBox(width: 20),
                                Container(
                                  width: 2,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 5,
                                  ),
                                  color: Color(0xff04B488),
                                ),
                              ],
                            ),
                            Column(
                              spacing: 23,
                              children: [
                                howitWork(
                                  icon: howItWorks[0]['icon'],
                                  text: howItWorks[0]['text'],
                                ),
                                howitWork(
                                  icon: howItWorks[1]['icon'],
                                  text: howItWorks[1]['text'],
                                ),
                                howitWork(
                                  icon: howItWorks[2]['icon'],
                                  text: howItWorks[2]['text'],
                                ),
                                howitWork(
                                  icon: howItWorks[3]['icon'],
                                  text: howItWorks[3]['text'],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Container(
                height: 100,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'What happens to your funds?',
                        style: TextStyle(color: Colors.black),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(Icons.check, size: 15),
                          SizedBox(width: 10),
                          Text(
                            'SIPs remain active',
                            style: TextStyle(fontSize: 12),
                          ),
                          Spacer(),
                          Icon(Icons.trending_up, size: 15),
                          SizedBox(width: 10),
                          Text(
                            'MFs keep growing',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(Icons.do_not_disturb, size: 15),
                          SizedBox(width: 10),
                          Text(
                            'No selling of MFs',
                            style: TextStyle(fontSize: 12),
                          ),
                          Spacer(),
                          Icon(Icons.lock, size: 15),
                          SizedBox(width: 10),
                          Text(
                            'Repay to unpledge',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Text(
              '© 2016-2025 Groww. All rights reserved.',
              style: TextStyle(color: Colors.blueGrey),
            ),
            SizedBox(height: 20),
            Column(
              children: [
                Row(
                  children: [
                    Checkbox(
                      activeColor: Color(0xff04B488),
                      value: isChecked,
                      onChanged: (value) {
                        setState(() {
                          isChecked = value!;
                        });
                      },
                    ),
                    Text(
                      'By clicking, I confirm that I have understood and accept...',
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isChecked
                            ? const Color(0xff04B488)
                            : Colors.grey, // disabled color
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      onPressed: isChecked ? () {} : null,
                      child: const Text(
                        'Check your loan limit',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
            FooterDesign(),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Row howitWork({required IconData icon, required String text}) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Color(0xffF0F0F2),
          child: Icon(icon, size: 20, color: Color(0xff04B488)),
        ),
        SizedBox(width: 20),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
