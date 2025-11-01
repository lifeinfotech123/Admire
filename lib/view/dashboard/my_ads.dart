import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:olx_india/view/category/my_ad_detail_screen.dart';
import 'package:provider/provider.dart';
import '../../provider/api_provider.dart';

class MyAdsScreen extends StatefulWidget {
  const MyAdsScreen({super.key});

  @override
  State<MyAdsScreen> createState() => _MyAdsScreenState();
}

class _MyAdsScreenState extends State<MyAdsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false).getMyAds();
    });
  }

  Future<void> _refreshMyAds() async {
    await Provider.of<ApiProvider>(context, listen: false).getMyAds();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'My Ads',
          style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold,color: Colors.white),
        ),
        backgroundColor: Colors.cyan,
        elevation: theme.appBarTheme.elevation,
      ),
      body: Consumer<ApiProvider>(
        builder: (context, apiProvider, child) {
          if (apiProvider.isLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: Color(0xFF0097A7),
                strokeWidth: 3.0,
              ),
            );
          }

          final products = apiProvider.getMyAdsModel?.products;

          if (products == null || products.isEmpty) {
            return _emptyAdsState(textTheme, theme);
          }

          return RefreshIndicator(
            onRefresh: _refreshMyAds,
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
                        // Left side image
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
                        // Right side content
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Price and status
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
                                // Title
                                Text(
                                  ad.productTitle ?? 'No Title',
                                  style: textTheme.titleMedium,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  ad.productDescription ?? 'No Title',
                                  style: textTheme.titleMedium,
                                  maxLines: 1,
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
    );
  }

  Widget _emptyAdsState(TextTheme textTheme, ThemeData theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
                Icons.store_mall_directory_rounded,
                size: 80,
                color: theme.iconTheme.color?.withOpacity(0.4)
            ),
            const SizedBox(height: 16),
            Text(
              'You haven\'t listed anything yet',
              style: textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Let go of what you don\'t use anymore.',
              style: textTheme.bodyMedium?.copyWith(
                color: theme.brightness == Brightness.light
                    ? Colors.grey.shade600
                    : Colors.grey.shade400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.post_add),
              label: Text(
                'Post an Ad',
                style: textTheme.bodyLarge?.copyWith(
                    color: theme.brightness == Brightness.light
                        ? Colors.white
                        : Colors.white
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.brightness == Brightness.light
                    ?    Colors.cyan
                    : theme.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 28),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}