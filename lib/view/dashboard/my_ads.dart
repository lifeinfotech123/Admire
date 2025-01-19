import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class MyAdsScreen extends StatefulWidget {
  const MyAdsScreen({super.key});

  @override
  State<MyAdsScreen> createState() => _MyAdsScreenState();
}

class _MyAdsScreenState extends State<MyAdsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'My Ads',
          style: TextStyle(
            color: Color(0xFF002F34),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          // TabBar
          Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey,
                  width: 1,
                ),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              indicatorColor: const Color(0xFF002F34),
              indicatorWeight: 4,
              labelColor: const Color(0xFF002F34),
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
              tabs: const [
                Tab(text: 'ADS'),
                Tab(text: 'FAVOURITES'),
              ],
            ),
          ),

          // TabBarView
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // ADS Tab
                Column(
                  children: [
                    // Want to sell more? section
                    Container(
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: Colors.blue[100],
                                  shape: BoxShape.circle,
                                ),
                                child: Stack(
                                  children: [
                                    Center(
                                      child: Icon(
                                        Icons.hexagon,
                                        size: 40,
                                        color: Colors.blue[400],
                                      ),
                                    ),
                                    const Center(
                                      child: Icon(
                                        Icons.attach_money,
                                        size: 24,
                                        color: Colors.yellow,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Want to sell more?',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF002F34),
                                    ),
                                  ),
                                  Text(
                                    'Post more Ads for less. Packages that\nhelp you save money.',
                                    style: TextStyle(
                                      color: Color(0xFF002F34),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF002F34),
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text('Show me packages'),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Empty state
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'You haven\'t listed anything yet',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF002F34),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Let go of what you don\'t use anymore',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 24),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF002F34),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text('Post'),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // FAVOURITES Tab
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'No favourites yet',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF002F34),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Items you like will appear here',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// // Custom painter for the empty state icon
// class EmptyStateIconPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final Paint paint = Paint()
//       ..style = PaintingStyle.fill;
//
//     // Draw bike
//     paint.color = const Color(0xFF002F34);
//     final Path bikePath = Path()
//       ..moveTo(size.width * 0.4, size.height * 0.5)
//       ..lineTo(size.width * 0.6, size.height * 0.5)
//       ..lineTo(size.width * 0.7, size.height * 0.6)
//       ..lineTo(size.width * 0.3, size.height * 0.6)
//       ..close();
//     canvas.drawPath(bikePath, paint);
//
//     // Draw house
//     paint.color = Colors.yellow;
//     final Path housePath = Path()
//       ..moveTo(size.width * 0.2, size.height * 0.3)
//       ..lineTo(size.width * 0.4, size.height * 0.2)
//       ..lineTo(size.width * 0.6, size.height * 0.3)
//       ..lineTo(size.width * 0.6, size.height * 0.4)
//       ..lineTo(size.width * 0.2, size.height * 0.4)
//       ..close();
//     canvas.drawPath(housePath, paint);
//
//     // Draw box
//     paint.color = Colors.cyan;
//     canvas.drawRect(
//       Rect.fromLTWH(
//         size.width * 0.6,
//         size.height * 0.3,
//         size.width * 0.2,
//         size.height * 0.2,
//       ),
//       paint,
//     );
//   }
//
//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }