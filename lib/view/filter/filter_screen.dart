import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:olx_india/components/custom_texfield.dart';
import 'package:provider/provider.dart';

import '../../components/main_app_button.dart';
import '../../provider/api_provider.dart';
import '../../resources/color.dart';
import 'filetered_product_screen.dart';
class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String location = "Bhuj, Gujarat, India";
  String timeFilter = "All Time";
  List<String> selectedColors = [];
  String? warranty;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: theme.iconTheme.color),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text('Filter', style: textTheme.headlineSmall),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                    },
                    child: Text('Reset', style: textTheme.bodyMedium?.copyWith(color: AppColors.cyan), ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Location', style: textTheme.titleMedium),
                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Row(
                        children: [
                          Icon(Icons.location_on, color: theme.iconTheme.color, size: 22),
                          const SizedBox(width: 16),
                          Expanded(child: Text(location, style: textTheme.bodyMedium)),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text('Budget(Price)', style: textTheme.titleMedium),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: theme.cardColor,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: TextField(
                              decoration: const InputDecoration(
                                hintText: 'Min',
                                border: InputBorder.none,
                              ),
                              keyboardType: TextInputType.number,
                              style: textTheme.bodyMedium,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: theme.cardColor,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: TextField(
                              decoration: const InputDecoration(
                                hintText: 'Max',
                                border: InputBorder.none,
                              ),
                              keyboardType: TextInputType.number,
                              style: textTheme.bodyMedium,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    Text('Keyword', style: textTheme.titleMedium),
                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: 'Search',
                          prefixIcon: Icon(Icons.search),
                          border: InputBorder.none,
                        ),
                        style: textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: MainAppButton(
                title: 'Apply Filter',
                onPressed: () async {
                  final provider = Provider.of<ApiProvider>(context, listen: false);
                  await provider.filterProduct(
                    minPrice: 100,
                    maxPrice: 50000,
                    keyword: 'samsunng',
                    categoryId: 1,
                    stateId: 1,
                    cityId: 1,
                  );
                  if (provider.filterProductData?.products != null) {
                    Get.to(() => FilteredProductScreen(products: provider.filterProductData!.products!));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
