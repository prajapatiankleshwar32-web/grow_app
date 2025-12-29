import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:grow_app/pages/footer_design.dart';

class ExploreWidget extends StatefulWidget {
  const ExploreWidget({super.key});

  @override
  State<ExploreWidget> createState() => _ExploreWidgetState();
}

class _ExploreWidgetState extends State<ExploreWidget> {
  final List<Map<String, dynamic>> mostBougtList = [
    {
      'shareimage':
          'https://assets-netstorage.groww.in/stock-assets/logos2/INE0VDM01015_1764432081.png',
      'sharename': 'Messho',
      'shareamount': '₹185.27',
      'shareincdec': '-16.30',
      'sharepercentage': '(8.13%)',
    },
    {
      'shareimage':
          'https://assets-netstorage.groww.in/stock-assets/logos2/JWL.webp',
      'sharename': 'Jupiter Wagons',
      'shareamount': '₹352.30',
      'shareincdec': '+41.55',
      'sharepercentage': '(13.46%)',
    },
    {
      'shareimage':
          'https://assets-netstorage.groww.in/stock-assets/logos2/BELRISE.webp',
      'sharename': 'Belrise Industri',
      'shareamount': '₹167.14',
      'shareincdec': '+8.79',
      'sharepercentage': '(5.51%)',
    },
    {
      'shareimage':
          'https://assets-netstorage.groww.in/mf-assets/logos/tata_groww.png',
      'sharename': 'TATSILV',
      'shareamount': '₹20.54',
      'shareincdec': '+0.17',
      'sharepercentage': '(0.83%)',
    },
  ];

  final List<Map<String, dynamic>> productAndTool = [
    {'productimage': 'images/mtf.svg', 'producttxt': 'MTF'},
    {'productimage': 'images/intraday.svg', 'producttxt': 'Intraday Screener'},
    {'productimage': 'images/bond.svg', 'producttxt': 'Bonds'},
    {'productimage': 'images/eventcalender.svg', 'producttxt': 'Events'},
    {'productimage': 'images/mint.svg', 'producttxt': 'IPO'},
  ];

  final List<Map<String, dynamic>> topMoverToday = [
    {
      'moversimage':
          'https://assets-netstorage.groww.in/stock-assets/logos2/CHOLAFIN.webp',
      'moversname': 'Cholamandalam Invest',
      'moversamount': '₹1,678.50',
      'moversincdec': '+93.60',
      'moverspercentage': '(5.91%)',
    },
    {
      'moversimage':
          'https://assets-netstorage.groww.in/stock-assets/logos2/IRFC.webp',
      'moversname': 'IRFC',
      'moversamount': '₹121.40',
      'moversincdec': '+4.40',
      'moverspercentage': '(3.76%)',
    },
    {
      'moversimage':
          'https://assets-netstorage.groww.in/stock-assets/logos2/COALINDIA.webp',
      'moversname': 'Coal India',
      'moversamount': '₹400.40',
      'moversincdec': '+14.15',
      'moverspercentage': '(3.66%)',
    },
    {
      'moversimage':
          'https://assets-netstorage.groww.in/stock-assets/logos2/AMBUJACEM.webp',
      'moversname': 'Ambuja Cements',
      'moversamount': '₹546.90',
      'moversincdec': '+6.95',
      'moverspercentage': '(1.29%)',
    },
  ];

  final List<Map<String, dynamic>> mostTradesinMtf = [
    {
      'mtflogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/Quadrant-Future-Tek-Ltd.png',
      'mtfname': 'Quadrant Future Tek',
      'mtfamout': '₹358.15',
      'mtfincdec': '+19.65',
      'mtfpercentage': '(5.81%)',
    },
    {
      'mtflogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/Cupid_16723626520_5185.png',
      'mtfname': 'Cupid',
      'mtfamout': '₹469.00',
      'mtfincdec': '+11.05',
      'mtfpercentage': '(2.41%)',
    },
    {
      'mtflogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/Persistent.webp',
      'mtfname': 'Persistent Systems',
      'mtfamout': '₹6,489.00',
      'mtfincdec': '-74.50',
      'mtfpercentage': '(1.14%)',
    },
    {
      'mtflogo':
          'https://assets-netstorage.groww.in/stock-assets/logos2/JWL.webp',
      'mtfname': 'Jupiter Wagons',
      'mtfamout': '₹352.30',
      'mtfincdec': '+41.55',
      'mtfpercentage': '(13.46%)',
    },
  ];

  final List<Map<String, dynamic>> topIntradayStocks = [
    {
      'intraimg':
          'https://assets-netstorage.groww.in/stock-assets/logos2/JWL.webp',
      'intratitle': 'Jupiter Wagons',
      'intraamount': '₹335.10',
      'intraincdec': '-0.90',
      'intrapercentage': '(0.25%)',
    },
    {
      'intraimg':
          'https://assets-netstorage.groww.in/mf-assets/logos/indiabulls_groww.png',
      'intratitle': 'Groww',
      'intraamount': '₹169.39',
      'intraincdec': '+8.58',
      'intrapercentage': '(8.75%)',
    },
    {
      'intraimg':
          'https://assets-netstorage.groww.in/stock-assets/logos2/JBMA.webp',
      'intratitle': 'JBM Auto',
      'intraamount': '₹640.50',
      'intraincdec': '+60.65',
      'intrapercentage': '(10.35%)',
    },
    {
      'intraimg':
          'https://assets-netstorage.groww.in/stock-assets/logos2/BELRISE.webp',
      'intratitle': 'Belrise Industries',
      'intraamount': '₹172.08',
      'intraincdec': '+3.87',
      'intrapercentage': '(2.29%)',
    },
  ];

  final List<Map<String, dynamic>> popularEtfs = [
    {
      'etflogo':
          'https://assets-netstorage.groww.in/mf-assets/logos/reliance_groww.png',
      'etptitle': 'Nippon India ETF Nifty 50 BeES',
      'etfamount': '₹296.18',
      'etfincdec': '+0.52',
      'etfpercentage': '(0.12%)',
    },
    {
      'etflogo':
          'https://assets-netstorage.groww.in/mf-assets/logos/icici_groww.png',
      'etptitle': 'ICICI Prudential Silver ETF',
      'etfamount': '₹218.18',
      'etfincdec': '+7.77',
      'etfpercentage': '(3.12%)',
    },
  ];

  final List<Map<String, dynamic>> etfByGroww = [
    {
      'etflogo':
          'https://assets-netstorage.groww.in/mf-assets/logos/indiabulls_groww.png',
      'etptitle': 'Groww Gold ETF',
      'etfamount': '₹134.30',
      'etfincdec': '-0.21',
      'etfpercentage': '(0.16%)',
    },
    {
      'etflogo':
          'https://assets-netstorage.groww.in/mf-assets/logos/indiabulls_groww.png',
      'etptitle': 'Groww Silver ETF',
      'etfamount': '₹215.18',
      'etfincdec': '+8.77',
      'etfpercentage': '(3.12%)',
    },
  ];

  final List<Map<String, dynamic>> stockNewsTodays = [
    {
      'stockimage':
          'https://assets-netstorage.groww.in/stock-assets/logos2/CamlinFine_47161285570_27793.png',
      'stocktitle': 'Camlin Fine Sciences',
      'stockamount': '₹153.30',
      'stockincdec': '-0.90',
      'stockpercentage': '(0.25%)',
    },
    {
      'stockimage':
          'https://assets-netstorage.groww.in/stock-assets/logos2/CANBK.webp',
      'stocktitle': 'Canara Bank',
      'stockamount': '₹150.10',
      'stockincdec': '-0.20',
      'stockpercentage': '(0.15%)',
    },
    {
      'stockimage':
          'https://assets-netstorage.groww.in/stock-assets/logos2/BisilPlast_59998129096_14861.png',
      'stocktitle': 'Karnawati Innovation',
      'stockamount': '₹2.12',
      'stockincdec': '+0.03',
      'stockpercentage': '(1.25%)',
    },
    {
      'stockimage':
          'https://assets-netstorage.groww.in/stock-assets/logos2/MAZDOCK.webp',
      'stocktitle': 'Mazagon Dock Shipbuilders',
      'stockamount': '₹2,537.50',
      'stockincdec': '+24.30',
      'stockpercentage': '(0.97%)',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15),
              Text(
                'Most Bought on Groww',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 20),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.3,
                ),
                itemCount: mostBougtList.length,
                itemBuilder: (context, index) {
                  return mostBoughtOnGroww(
                    image: mostBougtList[index]['shareimage'],
                    title: mostBougtList[index]['sharename'],
                    amount: mostBougtList[index]['shareamount'],
                    incdec: mostBougtList[index]['shareincdec'],
                    percentage: mostBougtList[index]['sharepercentage'],
                  );
                },
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Product and tools',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Text(
                    'See more',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.arrow_downward_rounded),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 100,
                child: ListView.separated(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: productAndTool.length,
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (context, index) => SizedBox(width: 40),
                  itemBuilder: (context, index) {
                    return productAndTools(
                      txt: productAndTool[index]['producttxt'],
                      images: productAndTool[index]['productimage'],
                    );
                  },
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Top Movers Today',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(color: Colors.black),
                    ),
                    child: Text(
                      ' Gainers ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(width: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(color: Colors.black),
                    ),
                    child: Text(
                      ' Losers ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(width: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(color: Colors.black),
                    ),
                    child: Text(
                      ' Large Cap ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.3,
                ),
                itemCount: topMoverToday.length,
                itemBuilder: (context, index) {
                  return topMoversToday(
                    image: topMoverToday[index]['moversimage'],
                    title: topMoverToday[index]['moversname'],
                    amount: topMoverToday[index]['moversamount'],
                    incdec: topMoverToday[index]['moversincdec'],
                    percentage: topMoverToday[index]['moverspercentage'],
                  );
                },
              ),
              SizedBox(height: 20),
              Text(
                'Most Trade in MTF',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 20),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.3,
                ),
                itemCount: mostTradesinMtf.length,
                itemBuilder: (context, index) {
                  return mostTradeMTF(
                    logo: mostTradesinMtf[index]['mtflogo'],
                    name: mostTradesinMtf[index]['mtfname'],
                    amount: mostTradesinMtf[index]['mtfamout'],
                    incdec: mostTradesinMtf[index]['mtfincdec'],
                    percentage: mostTradesinMtf[index]['mtfpercentage'],
                  );
                },
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Top Intraday Stocks',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Text(
                    'Intraday screener >',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ],
              ),
              SizedBox(height: 20),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.3,
                ),
                itemCount: 4,
                itemBuilder: (context, index) {
                  return topIntraStock(
                    image: topIntradayStocks[index]['intraimg'],
                    title: topIntradayStocks[index]['intratitle'],
                    amount: topIntradayStocks[index]['intraamount'],
                    incdec: topIntradayStocks[index]['intraincdec'],
                    percentage: topIntradayStocks[index]['intrapercentage'],
                  );
                },
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Popular ETFs for SIP',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Text(
                    'See More >',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ],
              ),
              SizedBox(height: 20),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.2,
                ),
                itemCount: popularEtfs.length,
                itemBuilder: (context, index) {
                  return popularEtf(
                    image: popularEtfs[index]['etflogo'],
                    title: popularEtfs[index]['etptitle'],
                    amount: popularEtfs[index]['etfamount'],
                    incdec: popularEtfs[index]['etfincdec'],
                    percentage: popularEtfs[index]['etfpercentage'],
                  );
                },
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'ETFs by Groww',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Text(
                    'See More >',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ],
              ),
              SizedBox(height: 20),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.3,
                ),
                itemCount: etfByGroww.length,
                itemBuilder: (context, index) {
                  return etfByGrow(
                    image: etfByGroww[index]['etflogo'],
                    title: etfByGroww[index]['etptitle'],
                    amount: etfByGroww[index]['etfamount'],
                    incdec: etfByGroww[index]['etfincdec'],
                    percentage: etfByGroww[index]['etfpercentage'],
                  );
                },
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Stocks in news today',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Text(
                    'Market News >',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ],
              ),
              SizedBox(height: 20),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.2,
                ),
                itemCount: stockNewsTodays.length,

                itemBuilder: (context, index) {
                  return stockNewsToday(
                    image: stockNewsTodays[index]['stockimage'],
                    title: stockNewsTodays[index]['stocktitle'],
                    amount: stockNewsTodays[index]['stockamount'],
                    incdec: stockNewsTodays[index]['stockincdec'],
                    percentage: stockNewsTodays[index]['stockpercentage'],
                  );
                },
              ),
              SizedBox(height: 30),
              FooterDesign(),
            ],
          ),
        ),
      ),
    );
  }

  Container stockNewsToday({
    required String image,
    required String title,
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
              child: Image.network(
                image,
                height: 30,
                width: 30,
                fit: BoxFit.cover,
              ),
            ),

            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            Spacer(),
            Text(amount, style: TextStyle(fontSize: 14)),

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

  Container etfByGrow({
    required String image,
    required String title,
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
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            Spacer(),
            Text(amount, style: TextStyle(fontSize: 14)),

            Row(
              children: [
                Text(incdec, style: TextStyle(fontSize: 12, color: Colors.red)),
                SizedBox(width: 2),
                Text(
                  percentage,
                  style: TextStyle(fontSize: 12, color: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Container popularEtf({
    required String image,
    required String title,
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
              borderRadius: BorderRadiusGeometry.circular(10),
              child: Image.network(image, height: 30, width: 30),
            ),

            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            Spacer(),
            Text(amount, style: TextStyle(fontSize: 14, color: Colors.black)),
            SizedBox(height: 3),
            Row(
              children: [
                Text(
                  incdec,
                  style: TextStyle(fontSize: 10, color: Colors.green),
                ),
                SizedBox(width: 2),
                Text(
                  percentage,
                  style: TextStyle(fontSize: 10, color: Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Container topIntraStock({
    required String image,
    required String title,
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
        padding: const EdgeInsets.all(10.0),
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
            Text(amount, style: TextStyle(fontSize: 14)),
            SizedBox(height: 3),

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

  Container mostTradeMTF({
    required String logo,
    required String name,
    required String amount,
    required String incdec,
    required String percentage,
  }) {
    return Container(
      height: 100,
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
              borderRadius: BorderRadiusGeometry.circular(10),
              child: Image.network(
                logo,
                height: 30,
                width: 30,
                fit: BoxFit.cover,
              ),
            ),

            Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
            Spacer(),
            Text(amount, style: TextStyle(fontSize: 14, color: Colors.black)),
            SizedBox(height: 3),
            Row(
              children: [
                Text(
                  incdec,
                  style: TextStyle(color: Colors.green, fontSize: 12),
                ),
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

  Container topMoversToday({
    required String image,
    required String title,
    required String amount,
    required String incdec,
    required String percentage,
  }) {
    return Container(
      padding: const EdgeInsets.all(8.0),

      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black),
      ),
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
          Text(amount, style: TextStyle(fontSize: 12)),
          SizedBox(height: 3),
          Row(
            children: [
              Text(incdec, style: TextStyle(color: Colors.green, fontSize: 12)),
              SizedBox(width: 2),
              Text(
                percentage,
                style: TextStyle(fontSize: 12, color: Colors.green),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Row productAndTools({required String images, required txt}) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(10),
              child: Center(child: SvgPicture.asset(images)),
            ),
            SizedBox(height: 3),
            Text(txt),
          ],
        ),
      ],
    );
  }

  Container mostBoughtOnGroww({
    required String image,
    required String title,
    required String amount,
    required String incdec,
    required String percentage,
  }) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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

            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            Spacer(),
            Text(amount, style: TextStyle(color: Colors.black, fontSize: 14)),

            Row(
              children: [
                Text(
                  incdec,
                  style: TextStyle(color: Colors.green, fontSize: 12),
                ),
                SizedBox(width: 2),
                Text(
                  percentage,
                  style: TextStyle(color: Colors.green, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
