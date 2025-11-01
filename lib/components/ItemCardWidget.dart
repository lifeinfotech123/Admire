import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class ItemCardWidget extends StatelessWidget {
  final String backgroundImage;
  final String price;
  final String smallDescription;
  final String location;
  final bool isLike;
  final VoidCallback onLikeTap;
  final VoidCallback onCardTap;

  const ItemCardWidget({
    Key? key,
    required this.backgroundImage,
    required this.price,
    required this.smallDescription,
    required this.location,
    required this.isLike,
    required this.onLikeTap,
    required this.onCardTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return LayoutBuilder(
      builder: (context, constraints) {
        double imageHeight = constraints.maxWidth * 0.6; // Responsive image height
        double padding = screenWidth * 0.03; // Dynamic padding
        double iconSize = screenWidth * 0.05; // Adjust icon size
        double textSize = screenWidth * 0.04; // Adjust text size

        return GestureDetector(
          onTap: onCardTap,
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image with like button
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                      child: Image.network(
                        backgroundImage,
                        height: imageHeight,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          height: imageHeight,
                          color: Colors.grey.shade300,
                          child: Icon(Icons.image_not_supported, color: Colors.grey, size: iconSize),
                        ),
                      ),
                    ),
                    
                  ],
                ),
                // Item details
                Padding(
                  padding: EdgeInsets.all(padding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '₹ $price',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: textSize * 1.2,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        smallDescription,
                        style: TextStyle(fontSize: textSize),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.location_on, size: iconSize * 0.8, color: Colors.grey),
                          SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              location,
                              style: TextStyle(
                                fontSize: textSize * 0.8,
                                color: Colors.grey,
                              ),
                              overflow: TextOverflow.ellipsis,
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
        );
      },
    );
  }
}
