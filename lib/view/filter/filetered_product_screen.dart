import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:olx_india/view/Item_details/Item_details_screen.dart';

import '../../model/filter/filter_product_data.dart';
class FilteredProductScreen extends StatelessWidget {
  final List<FilterProductDataProducts> products;

  const FilteredProductScreen({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Filtered Products",style: TextStyle(color: Colors.white),),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              leading: product.thumbnailImage != null
                  ? Image.network('https://admire.net.in/${product.thumbnailImage}', width: 60, fit: BoxFit.cover)
                  : const Icon(Icons.image_not_supported),
              title: Text(product.productTitle ?? 'No Title'),
              subtitle: Text("₹${product.productPrice ?? ''} • ${product.cityName ?? ''}"),
              onTap: () {
                Get.to(ItemDetailsScreen( productId: "", mainProductId: product.productId.toString(),));
                // Navigate to detail screen if needed
              },
            ),
          );
        },
      ),
    );
  }
}
