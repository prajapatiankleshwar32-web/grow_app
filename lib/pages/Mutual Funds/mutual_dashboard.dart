import 'package:flutter/material.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:grow_app/pages/footer_design.dart';

class MutualDashboard extends StatefulWidget {
  const MutualDashboard({super.key});

  @override
  State<MutualDashboard> createState() => _MutualDashboardState();
}

class _MutualDashboardState extends State<MutualDashboard> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Container(
              height: 200,
              width: double.infinity,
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
                      'HOLDING (2)',
                      style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                    ),
                    Row(
                      children: [
                        Text(
                          '₹41,878',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        Spacer(),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.circle,
                          ),
                          child: CircleAvatar(
                            radius: 14,
                            backgroundColor: Colors.white,
                            child: Icon(Icons.visibility, size: 18),
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.circle,
                          ),
                          child: CircleAvatar(
                            radius: 14,
                            backgroundColor: Colors.white,
                            child: Icon(Icons.trending_up, size: 18),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    DottedLine(
                      direction: Axis.horizontal,
                      lineLength: double.infinity,
                      lineThickness: 1,
                      dashLength: 5.0,
                      dashColor: Colors.black54,
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          '1D returns',
                          style: TextStyle(color: Colors.black87, fontSize: 14),
                        ),
                        Spacer(),
                        Text(
                          '-₹191.50 (0.47%)',
                          style: TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          'Total returns',
                          style: TextStyle(color: Colors.black87, fontSize: 14),
                        ),
                        Spacer(),
                        Text(
                          '+₹1,880.50 (4.7%)',
                          style: TextStyle(
                            color: const Color(0xFF04B488),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          'Invested',
                          style: TextStyle(color: Colors.black87),
                        ),
                        Spacer(),
                        Text(
                          '₹39,998',
                          style: TextStyle(color: Colors.black, fontSize: 12),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          'XIRR  ^',
                          style: TextStyle(color: Colors.black87),
                        ),
                        Spacer(),
                        Text(
                          '12.34%',
                          style: TextStyle(color: Colors.black, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Row(
              children: [
                Column(
                  children: [
                    Text(
                      'Sort',
                      style: TextStyle(
                        fontSize: 12,
                        decoration: TextDecoration.underline,
                        decorationThickness: 2,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 3),
                Icon(Icons.sort, size: 12),
                Spacer(),
                Text(
                  '< > Return (%)',
                  style: TextStyle(
                    fontSize: 12,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Helios Flexi Cap Fund Growth',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Text(
                      '₹1,138',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF04B488),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Text('External', style: TextStyle(fontSize: 10)),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Text('Regular', style: TextStyle(fontSize: 10)),
                      ),
                    ),
                    Spacer(),
                    Text(
                      '(₹ 5.69%)',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF04B488),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Divider(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'WhiteOak Capital Multi Cap Fund Growth',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Text(
                      '₹1,138',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF04B488),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Text('External', style: TextStyle(fontSize: 10)),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Text('Regular', style: TextStyle(fontSize: 10)),
                      ),
                    ),
                    Spacer(),
                    Text(
                      '(₹ 5.69%)',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF04B488),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Divider(),
              ],
            ),
          ),
          SizedBox(height: 20),
          FooterDesign(),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
