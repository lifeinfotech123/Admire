import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:olx_india/view/category/my_ad_detail_screen.dart';
import 'package:olx_india/view/filter/filter_screen.dart';
import 'package:provider/provider.dart';

import '../../provider/category_provider/category_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/category_provider/category_provider.dart';
class GetProductOnCatScreen extends StatefulWidget {
  final String categoryId;
  const GetProductOnCatScreen({super.key, required this.categoryId});

  @override
  State<GetProductOnCatScreen> createState() => _GetProductOnCatScreenState();
}

class _GetProductOnCatScreenState extends State<GetProductOnCatScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CategoryProvider>(context, listen: false)
          .fetchProductByCategoryId(widget.categoryId);
    });
  }

  Future<void> _refreshCategoryProducts() async {
    await Provider.of<CategoryProvider>(context, listen: false)
        .fetchProductByCategoryId(widget.categoryId);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          'Category Products',
          style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold,color: Colors.white),
        ),
        backgroundColor: Colors.cyan,
        elevation: theme.appBarTheme.elevation,
      ),
      body: Consumer<CategoryProvider>(
        builder: (context, provider, child) {
          final products = provider.productByCategoryIDModel?.products;

          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator(color: theme.primaryColor));
          }

          if (products == null || products.isEmpty) {
            return Center(child: Text("No products found", style: textTheme.titleMedium));
          }

          return RefreshIndicator(
            onRefresh: _refreshCategoryProducts,
            color: theme.primaryColor,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final ad = products[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: theme.cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: theme.brightness == Brightness.light
                            ? Colors.grey.withOpacity(0.2)
                            : Colors.black.withOpacity(0.3),
                        spreadRadius: 1,
                        blurRadius: 3,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: InkWell(
                    onTap: () {
                      Get.to(MyAdDetailScreen(
                        productId: ad.productId.toString(),
                        subCategoryId: ad.subCategoryId.toString(),
                        mainProductId: ad.id.toString(),
                      ));
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(12),
                            bottomLeft: Radius.circular(12),
                          ),
                          child: ad.thumbnailImage != null
                              ? Image.network(
                            "https://admire.net.in/${ad.thumbnailImage}",
                            width: 140,
                            height: 140,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 140,
                                height: 140,
                                color: theme.brightness == Brightness.light
                                    ? Colors.grey.shade200
                                    : Colors.grey.shade800,
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 40,
                                  color: theme.brightness == Brightness.light
                                      ? Colors.grey.shade400
                                      : Colors.grey.shade600,
                                ),
                              );
                            },
                          )
                              : Container(
                            width: 140,
                            height: 140,
                            color: theme.brightness == Brightness.light
                                ? Colors.grey.shade200
                                : Colors.grey.shade800,
                            child: Icon(
                              Icons.image,
                              size: 40,
                              color: theme.brightness == Brightness.light
                                  ? Colors.grey.shade400
                                  : Colors.grey.shade600,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "₹${ad.productPrice?.toString() ?? '0.00'}",
                                      style: textTheme.titleMedium?.copyWith(
                                        color: Colors.cyan,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  ad.productTitle ?? 'No Title',
                                  style: textTheme.titleMedium,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  ad.productDescription ?? '',
                                  style: textTheme.bodyMedium,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      // bottomNavigationBar: Container(
      //   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      //   decoration: BoxDecoration(
      //     color: theme.cardColor,
      //     boxShadow: [
      //       BoxShadow(
      //         color: Colors.black.withOpacity(0.05),
      //         blurRadius: 8,
      //         offset: const Offset(0, -1),
      //       ),
      //     ],
      //   ),
      //   child: SafeArea(
      //     child: Row(
      //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //       children: [
      //         _buildActionButton(
      //           context,
      //           icon: Icons.filter_list,
      //           label: 'Filter',
      //           onTap: () {
      //             Get.to(FilterScreen());
      //           },
      //         ),
      //         Container(
      //           height: 30,
      //           width: 1,
      //           color: Colors.grey.withOpacity(0.3),
      //         ),
      //         _buildActionButton(
      //           context,
      //           icon: Icons.sort,
      //           label: 'Sort By',
      //           onTap: () {
      //             _showSortBottomSheet(context);
      //           },
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
    );
  }

  Widget _buildActionButton(BuildContext context,
      {required IconData icon, required String label, required VoidCallback onTap}) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 20, color: Theme.of(context).primaryColor),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showSortBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Sort by',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            _buildSortOption(context, 'Default'),
            _buildSortOption(context, 'New to Old'),
            _buildSortOption(context, 'Old to New'),
            _buildSortOption(context, 'Price High to Low'),
            _buildSortOption(context, 'Price Low to High'),
            const SizedBox(height: 10),
          ],
        );
      },
    );
  }

  Widget _buildSortOption(BuildContext context, String label) {
    return ListTile(
      title: Text(label),
      onTap: () {
        Navigator.pop(context);
        // Handle sorting logic
        print('Selected: $label');
      },
    );
  }
}
