import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grow_app/pages/footer_design.dart';

class MutualExploreWidget extends StatefulWidget {
  const MutualExploreWidget({super.key});

  @override
  State<MutualExploreWidget> createState() => _ExploreWidgetState();
}

class _ExploreWidgetState extends State<MutualExploreWidget> {
  final List<Map<String, dynamic>> popularFunds = [
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/sbi_groww.png',
      'title': 'SBI Gold Fund',
      'amount': '+34.55%',
      'year': '3Y',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/ppfas_groww.png',
      'title': 'Parag Parikh Flexi Cap Fund',
      'amount': '+23.7%',
      'year': '3Y',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/idfc_groww.png',
      'title': 'Bandhan Small Cap Fund',
      'amount': '+33.3%',
      'year': '3Y',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/reliance_groww.png',
      'title': 'Nippon India Silver ETF Fund',
      'amount': '+45.8%',
      'year': '3Y',
    },
  ];

  final List<Map<String, dynamic>> colletionList = [
    {'image': 'images/highreturn.svg', 'title': 'High return'},
    {'image': 'images/bestsip.svg', 'title': 'Best SIP Funds'},
    {'image': 'images/gold.svg', 'title': 'Gold & Silver Funds'},
    {'image': 'images/largecap.svg', 'title': 'Large Cap'},
    {'image': 'images/midcap.svg', 'title': 'Mid Cap'},
    {'image': 'images/smallcap.svg', 'title': 'Small Cap'},
  ];

  final List<Map<String, dynamic>> fundsByGroww = [
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/indiabulls_groww.png',
      'title': 'Groww Multicap Fund',
      'minus': '--',
      'na': 'NA',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/indiabulls_groww.png',
      'title': 'Groww Gold ETF FOF Fund',
      'minus': '--',
      'na': 'NA',
    },
  ];

  final List<Map<String, dynamic>> productandTools = [
    {'image': 'images/importfunds.svg', 'title': 'Import funds'},
    {'image': 'images/Nfolight.svg', 'title': 'NFOs'},
    {'image': 'images/sipcalculator.svg', 'title': 'SIP calculator'},
    {'image': 'images/comparefunds.svg', 'title': 'Compare funds'},
    {'image': 'images/screener.svg', 'title': 'MF Sceeners'},
  ];

  final List<Map<String, dynamic>> allMutualFunds = [
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/sbi_groww.png',
      'title': 'SBI Gold Fund',
      'percentage': '34.0%',
      'star': 'Commodities Gold . 5 *',
      'year': '3Y',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/reliance_groww.png',
      'title': 'Nippon India Silver ETF FoF Fund',
      'percentage': '45.69%',
      'star': 'Commodities Silver',
      'year': '3Y',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/ppfas_groww.png',
      'title': 'Parag Parikh Flexi Cap Fund ',
      'percentage': '23.66%',
      'star': 'Equity Flexi Cap . 5 *',
      'year': '3Y',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/hdfc_groww.png',
      'title': 'HDFC Silver ETF FoF Fund',
      'percentage': '48.17%',
      'star': 'Commodities Silver',
      'year': '3Y',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/idfc_groww.png',
      'title': 'Bandhan Small Cap Fund',
      'percentage': '32.12%',
      'star': 'Equity Small Cap - 5 *',
      'year': '3Y',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/motilal_groww.png',
      'title': 'Motilal Oswal Midcap Fund',
      'percentage': '27.18%',
      'star': 'Equity Mid Cap - 5 *',
      'year': '3Y',
    },
    {
      'image':
          'https://assets-netstorage.groww.in/mf-assets/logos/axis_groww.png',
      'title': 'Axis Silver FoF',
      'percentage': '48.36%',
      'star': 'Commodities Silver',
      'year': '3Y',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    'Popular Funds',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  Text(
                    'View all >',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 4,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.3,
                ),

                itemBuilder: (context, index) {
                  return popularFund(
                    image: popularFunds[index]['image'],
                    title: popularFunds[index]['title'],
                    amount: popularFunds[index]['amount'],
                    year: popularFunds[index]['year'],
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Collection',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: colletionList.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.3,
              ),
              itemBuilder: (context, index) {
                return collection(
                  image: colletionList[index]['image'],
                  title: colletionList[index]['title'],
                );
              },
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    'Funds by Groww',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  Text(
                    'View all >',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: const Color.fromARGB(255, 96, 95, 95),
                    ),
                  ),
                  SizedBox(width: 10),
                  SizedBox(height: 10),
                ],
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: fundsByGroww.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.3,
              ),
              itemBuilder: (context, index) {
                return fundByGroww(
                  image: fundsByGroww[index]['image'],
                  title: fundsByGroww[index]['title'],
                  minus: fundsByGroww[index]['minus'],
                  na: fundsByGroww[index]['na'],
                );
              },
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                'Product & tools',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            //SizedBox(height: 10),
            SizedBox(
              height: 80,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: 5,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return productAndTool(
                      image: productandTools[index]['image'],
                      title: productandTools[index]['title'],
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'All Mutual Funds',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 430,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: allMutualFunds.length,
                scrollDirection: Axis.vertical,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return allMutual(
                    image: allMutualFunds[index]['image'],
                    title: allMutualFunds[index]['title'],
                    percentage: allMutualFunds[index]['percentage'],
                    star: allMutualFunds[index]['star'],
                    year: allMutualFunds[index]['year'],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    'View all',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  Text(
                    '>',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Divider(),
            SizedBox(height: 20),
            FooterDesign(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Row allMutual({
    required String image,
    required String title,
    required String percentage,
    required String star,
    required String year,
  }) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              image,
              height: 30,
              width: 30,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          Spacer(),
                          Text(
                            percentage,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            star,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: Colors.blueGrey,
                            ),
                          ),
                          Spacer(),
                          Text(
                            year,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ],
                      ),
                      Divider(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Row productAndTool({required String image, required String title}) {
    return Row(
      children: [
        Column(
          children: [
            SvgPicture.asset(image, height: 30, width: 30),
            SizedBox(height: 10),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        SizedBox(width: 60),
      ],
    );
  }

  Padding fundByGroww({
    required String image,
    required String title,
    required String minus,
    required String na,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                child: Image.network(
                  image,
                  height: 30,
                  width: 30,
                  fit: BoxFit.cover,
                ),
              ),
              Text(
                'Groww Multicap Fund',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Spacer(),
              Row(children: [Text('--'), Spacer(), Text('NA')]),
            ],
          ),
        ),
      ),
    );
  }

  Container collection({required String image, required String title}) {
    return Container(
      child: Column(
        children: [
          ClipRRect(
            child: SvgPicture.asset(
              image,
              height: 50,
              width: 50,
              fit: BoxFit.cover,
            ),
          ),
          Text(
            textAlign: TextAlign.center,
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Container popularFund({
    required String image,
    required String title,
    required String amount,
    required String year,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(10),
              child: Image.network(
                image,
                height: 30,
                width: 30,
                fit: BoxFit.cover,
              ),
            ),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            Spacer(),
            Row(
              children: [
                Text(
                  amount,
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Spacer(),
                Text(
                  year,
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
