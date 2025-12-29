import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grow_app/pages/footer_design.dart';

class Page1Details extends StatefulWidget {
  const Page1Details({super.key});

  @override
  State<Page1Details> createState() => _Page1DetailsState();
}

class _Page1DetailsState extends State<Page1Details> {
  final List<Map<String, dynamic>> howItWorks = [
    {
      'icon': Icons.currency_rupee_sharp,
      'text': 'Check your approved Loan amount',
    },
    {
      'icon': Icons.local_offer_outlined,
      'text': 'Choose your loan amount and EMI',
    },
    {'icon': Icons.person, 'text': 'Setup Autopay and complete KYC'},
    {'icon': Icons.store, 'text': 'Seamless EMI auto-repayments'},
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
              'Personal Loan',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 30),
            Text(
              'LOAN UP TO',
              style: TextStyle(fontSize: 12, color: Colors.blueGrey),
            ),
            Text(
              '₹33,800',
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
                height: 170,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey),
                ),
                child: Column(
                  children: [
                    Text(
                      'Instant hassle free money',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      'Finance your dreams with flexible EMI plans',
                      style: TextStyle(color: Colors.blueGrey, fontSize: 14),
                    ),
                    SizedBox(height: 25),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              SvgPicture.asset(
                                'images/largecap.svg',
                                height: 40,
                                width: 40,
                                fit: BoxFit.contain,
                              ),
                              Center(
                                child: Text(
                                  'No Paperwork\n required',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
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
                              Center(
                                child: Text(
                                  'Disbursal in 10 \n minutes',
                                  style: TextStyle(fontSize: 12),
                                ),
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
                              Center(
                                child: Text(
                                  'No Hidden\n charges',
                                  style: TextStyle(fontSize: 12),
                                ),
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
                padding: const EdgeInsets.all(8.0),

                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Color(0xff04B488),
                ),
                child: Center(
                  child: Text(
                    'Check your loan limit',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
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
