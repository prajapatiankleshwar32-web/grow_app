import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grow_app/pages/footer_design.dart';

class PositionWidget extends StatefulWidget {
  const PositionWidget({super.key});

  @override
  State<PositionWidget> createState() => _PositionWidgetState();
}

class _PositionWidgetState extends State<PositionWidget> {
  final List<Map<String, dynamic>> priceChanges5Min = [
    {
      '5minlogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/BajelProjectsLtd_49283474_76479.png',
      '5mintitle': 'Bajel Projects',
      '5minamount': '₹175.80',
      '5minincdec': '-0.66',
      '5minpercentage': '(0.37%)',
    },
    {
      '5minlogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/ShilcharTech_32384822567_6082.png',
      '5mintitle': 'Shilchar Technologies',
      '5minamount': '₹4,024.50',
      '5minincdec': '+54.66',
      '5minpercentage': '(1.37%)',
    },
  ];

  final List<Map<String, dynamic>> priceChanges15Min = [
    {
      '15minlogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/INDUSTOWER.webp',
      '15mintitle': 'Indus Towers',
      '15minamount': '₹423.90',
      '15minincdec': '+9.55',
      '15minpercentage': '(2.30%)',
    },
    {
      '15minlogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/NATIONALUM.webp',
      '15mintitle': 'National Aluminium Co',
      '15minamount': '₹295.30',
      '15minincdec': '+5.66',
      '15minpercentage': '(1.77%)',
    },
    {
      '15minlogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/MOTILALOFS.webp',
      '15mintitle': 'MO Financial',
      '15minamount': '₹893.60',
      '15minincdec': '+12.55',
      '15minpercentage': '(1.42%)',
    },
    {
      '15minlogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/LICHSGFIN.webp',
      '15mintitle': 'LIC Housing Finance',
      '15minamount': '₹539.45',
      '15minincdec': '+5.66',
      '15minpercentage': '(1.07%)',
    },
  ];

  final List<Map<String, dynamic>> priceChanges1Hours = [
    {
      '1Hourlogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/M&MFIN.webp',
      '1Hourtitle': 'Mah & Mah Finl. Serv',
      '1Houramount': '₹389.80',
      '1Hourincdec': '+3.45',
      '1Hourpercentage': '(0.89%)',
    },
    {
      '1Hourlogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/PRESTIGE.webp',
      '1Hourtitle': 'Prestige Estates Projects',
      '1Houramount': '₹1,615.80',
      '1Hourincdec': '+13.66',
      '1Hourpercentage': '(0.82%)',
    },
    {
      '1Hourlogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/PREMIERENE.webp',
      '1Hourtitle': 'Premier Energies',
      '1Houramount': '₹886.65',
      '1Hourincdec': '+6.66',
      '1Hourpercentage': '(0.70%)',
    },
    {
      '1Hourlogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/VOLTAS.webp',
      '1Hourtitle': 'Voltas',
      '1Houramount': '₹1,1394.80',
      '1Hourincdec': '+9.66',
      '1Hourpercentage': '(0.66%)',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: SingleChildScrollView(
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
              'No open equity intraday or MTF position',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Price change > 1%',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 15),

                  // TAB BAR
                  TabBar(
                    indicator: UnderlineTabIndicator(
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                    dividerColor: Colors.transparent,
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    overlayColor: WidgetStateProperty.resolveWith<Color?>((
                      Set<WidgetState> states,
                    ) {
                      return Colors.transparent;
                    }),
                    tabs: [
                      Tab(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: 70,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.black),
                            ),
                            child: Center(child: Text('5 min')),
                          ),
                        ),
                      ),
                      Tab(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: 70,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.black),
                            ),
                            child: Center(child: Text('15 Min')),
                          ),
                        ),
                      ),
                      Tab(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: 70,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.black),
                            ),
                            child: Center(child: Text('1 Hour')),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  // TAB BAR VIEW (SAME PAGE)
                  SizedBox(
                    height: 400,
                    child: TabBarView(
                      children: [
                        //Center(child: Text('5 mins data')),
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GridView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10,
                                    crossAxisSpacing: 10,
                                    childAspectRatio: 1.3,
                                  ),
                              itemCount: priceChanges5Min.length,
                              itemBuilder: (context, index) {
                                return priceChange5min(
                                  image: priceChanges5Min[index]['5minlogo'],
                                  titile: priceChanges5Min[index]['5mintitle'],
                                  amount: priceChanges5Min[index]['5minamount'],
                                  incdec: priceChanges5Min[index]['5minincdec'],
                                  percentage:
                                      priceChanges5Min[index]['5minpercentage'],
                                );
                              },
                            ),
                          ),
                        ),
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GridView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10,
                                    crossAxisSpacing: 10,
                                    childAspectRatio: 1.3,
                                  ),
                              itemCount: priceChanges15Min.length,
                              itemBuilder: (context, index) {
                                return priceChange5min(
                                  image: priceChanges15Min[index]['15minlogo'],
                                  titile:
                                      priceChanges15Min[index]['15mintitle'],
                                  amount:
                                      priceChanges15Min[index]['15minamount'],
                                  incdec:
                                      priceChanges15Min[index]['15minincdec'],
                                  percentage:
                                      priceChanges15Min[index]['15minpercentage'],
                                );
                              },
                            ),
                          ),
                        ),
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GridView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10,
                                    crossAxisSpacing: 10,
                                    childAspectRatio: 1.3,
                                  ),
                              itemCount: priceChanges15Min.length,
                              itemBuilder: (context, index) {
                                return priceChange1Hour(
                                  image: priceChanges1Hours[index]['1Hourlogo'],
                                  titile:
                                      priceChanges1Hours[index]['1Hourtitle'],
                                  amount:
                                      priceChanges1Hours[index]['1Houramount'],
                                  incdec:
                                      priceChanges1Hours[index]['1Hourincdec'],
                                  percentage:
                                      priceChanges1Hours[index]['1Hourpercentage'],
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            FooterDesign(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Container priceChange5min({
    required String image,
    required String titile,
    required String amount,
    required String incdec,
    required String percentage,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image,
                height: 30,
                width: 30,
                fit: BoxFit.cover,
              ),
            ),

            Text(titile, style: TextStyle(fontWeight: FontWeight.bold)),
            Spacer(),
            Text(amount, style: TextStyle(fontSize: 14)),
            SizedBox(height: 2),
            Row(
              children: [
                Text(
                  incdec,
                  style: TextStyle(fontSize: 12, color: Colors.green),
                ),
                SizedBox(width: 2),
                Text(
                  percentage,
                  style: TextStyle(fontSize: 12, color: Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Container priceChange15min({
    required String image,
    required String titile,
    required String amount,
    required String incdec,
    required String percentage,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image,
                height: 30,
                width: 30,
                fit: BoxFit.cover,
              ),
            ),

            Text(titile, style: TextStyle(fontWeight: FontWeight.bold)),
            Spacer(),
            Text(amount, style: TextStyle(fontSize: 14)),
            SizedBox(height: 2),
            Row(
              children: [
                Text(
                  incdec,
                  style: TextStyle(fontSize: 12, color: Colors.green),
                ),
                SizedBox(width: 2),
                Text(
                  percentage,
                  style: TextStyle(fontSize: 12, color: Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Container priceChange1Hour({
    required String image,
    required String titile,
    required String amount,
    required String incdec,
    required String percentage,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image,
                height: 30,
                width: 30,
                fit: BoxFit.cover,
              ),
            ),

            Text(titile, style: TextStyle(fontWeight: FontWeight.bold)),
            Spacer(),
            Text(amount, style: TextStyle(fontSize: 14)),
            SizedBox(height: 2),
            Row(
              children: [
                Text(
                  incdec,
                  style: TextStyle(fontSize: 12, color: Colors.green),
                ),
                SizedBox(width: 2),
                Text(
                  percentage,
                  style: TextStyle(fontSize: 12, color: Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
