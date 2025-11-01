import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:olx_india/components/custom_appbar.dart';
import 'package:olx_india/view/category/sub_category_screen.dart';
import 'package:provider/provider.dart';

import '../../provider/category_provider/category_provider.dart';


class CategoryData extends StatelessWidget {
  const CategoryData({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Categories',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20, // Slightly smaller title
          ),
        ),

      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4), // Reduced padding
            child: Text(
              'Explore Categories',
              style: theme.textTheme.titleLarge?.copyWith( // Changed from headlineSmall to titleLarge
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), // Reduced padding
            child: Text(
              'Find what you need by browsing our collections',
              style: theme.textTheme.bodySmall?.copyWith( // Changed from bodyMedium to bodySmall
                color: Colors.grey[600],
              ),
            ),
          ),
          Consumer<CategoryProvider>(
            builder: (context, categoryProvider, child) {
              if (categoryProvider.isLoading) {
                return const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (categoryProvider.categories.isEmpty) {
                return Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.category_outlined,
                          size: 48, // Smaller icon
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 12), // Reduced spacing
                        Text(
                          "No categories found",
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: () {
                            // Implement refresh functionality
                            // categoryProvider.fetchCategories();
                          },
                          child: const Text("Refresh"),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12.0), // Reduced padding
                  child: GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, // Changed from 2 to 3 columns
                      childAspectRatio: 0.75, // Adjusted for smaller cards
                      crossAxisSpacing: 12, // Reduced spacing
                      mainAxisSpacing: 12, // Reduced spacing
                    ),
                    itemCount: categoryProvider.categories.length,
                    itemBuilder: (context, index) {
                      var category = categoryProvider.categories[index];
                      return GestureDetector(
                        onTap: () {
                          Get.to(() => SubCategoryScreen(category.id.toString()));

                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12), // Smaller radius
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                spreadRadius: 1,
                                blurRadius: 3, // Smaller blur
                                offset: const Offset(0, 1), // Smaller offset
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 3,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Color((Random().nextDouble() * 0xFFFFFF).toInt()).withOpacity(0.2),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(12), // Smaller radius
                                      topRight: Radius.circular(12), // Smaller radius
                                    ),
                                  ),
                                  child: Center(
                                    child: "https://admire.net.in/"+category.categoryImage.toString() != null
                                        ? ClipRRect(
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(12), // Smaller radius
                                        topRight: Radius.circular(12), // Smaller radius
                                      ),
                                      child: Image.network(
                                        "https://admire.net.in/"+category.categoryImage!,
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        height: double.infinity,
                                        errorBuilder: (context, error, stackTrace) => Icon(
                                          Icons.image_not_supported_outlined,
                                          size: 32, // Smaller icon
                                          color: theme.primaryColor,
                                        ),
                                      ),
                                    )
                                        : Icon(
                                      Icons.category,
                                      size: 36, // Smaller icon
                                      color: theme.primaryColor,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0), // Reduced padding
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        category.categoryName ?? 'Unknown',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14, // Smaller font
                                            color: Colors.black
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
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
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}