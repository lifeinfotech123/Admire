import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../model/product_detail_model.dart';
import '../../provider/api_provider.dart';
import '../../provider/category_provider/category_provider.dart';
import '../Item_details/Item_details_screen.dart';
import 'edit_product_sceen.dart';


class MyAdDetailScreen extends StatefulWidget {
  final String productId;
  final String mainProductId;
  final String? subCategoryId;

  const MyAdDetailScreen({
    super.key,
    required this.productId, required this.mainProductId, this.subCategoryId,
  });

  @override
  _MyAdDetailScreenState createState() => _MyAdDetailScreenState();
}

class _MyAdDetailScreenState extends State<MyAdDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<CategoryProvider>(context, listen: false)
          .fetchProductDetails(widget.productId);
      _initialize();
      Provider.of<ApiProvider>(context,listen: false).fetchReportReasons();
      print("porductID:::::::::"+widget.mainProductId);
    });

  }
  String Id = '';
  Future<void> _initialize() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    Id = prefs.getString('user_id') ?? ''; // Use getString instead of get
    print("zaidId"+Id);
  }
  int? _selectedReasonId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<CategoryProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator(
              color: Color(0xFF0097A7),
              strokeWidth: 3.0,
            ),);
          }

          final product = provider.productDetailsModel?.product;
          if (product == null) {
            return const Center(child: Text("Product details not available"));
          }

          return CustomScrollView(
            slivers: [

              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildProductCarousel(context, product),
                    _buildProductHeader(product),
                    _buildPriceAndAvailability(product),
                    _buildDivider(),
                    _buildDetailsSection("Description", product.productDescription ?? 'No description available'),
                    _buildDivider(),
                    _buildCategoryInfo(product),
                    _buildCustomFieldInfo(product),
                    _buildDivider(),
                    _buildLocationInfo(product),
                    _buildDivider(),
                    _buildRatingsReviewsSection(context,product),
                    _buildSellerInfo(product),
                    _buildDivider(),
                    _buildAdditionalInfo(product),
                    _buildReportSection(context, product),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: Consumer<CategoryProvider>(
        builder: (context, provider, child) {
          final product = provider.productDetailsModel?.product;
          if (product == null) {
            return const SizedBox.shrink(); // Return an empty widget if product is null
          }
          return _buildBottomActions(context, product);
        },
      ),

    );
  }


  Widget _buildReportSection(BuildContext context, Product product) {
    return Consumer<ApiProvider>(
      builder: (context, apiProvider, child) {
        if (apiProvider.isLoading) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 32.0),
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          );
        }

        final reportReasons = apiProvider.getReportModel?.reportReasons ?? [];

        if (reportReasons.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              elevation: 2,
              shadowColor: Colors.black.withOpacity(0.1),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.warning_amber_rounded, color: Colors.orange[700], size: 30),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'No report reasons available at the moment.',
                        style: TextStyle(fontSize: 16, color: Colors.grey[800], height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return Container(

          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 3,
            color: Colors.white,
            shadowColor: Colors.black.withOpacity(0.08),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header section with icon and title
                  Container(
                    padding: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Colors.grey[200]!, width: 1),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.report_problem_outlined,
                            color: Theme.of(context).colorScheme.primary,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Report this item',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[850],
                                  height: 1.3,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'If you find any issue with this product, please let us know.',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Dropdown field
                  Text(
                    'Select a reason',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonFormField<int>(
                      decoration: InputDecoration(
                        hintText: 'Choose reason',
                        hintStyle: TextStyle(color: Colors.grey[500]),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                      icon: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey[600]),
                      isExpanded: true,
                      value: _selectedReasonId,
                      items: reportReasons.map((reason) {
                        return DropdownMenuItem<int>(
                          value: reason.id,
                          child: Text(
                            reason.reportReasonDescription ?? "Unknown Reason",
                            style: TextStyle(color: Colors.grey[800], fontSize: 15),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedReasonId = value;
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Submit button
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _selectedReasonId != null
                          ? () {
                        apiProvider.sendReport(
                          context,
                          product.id.toString(),
                          _selectedReasonId.toString(),
                        );

                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            title: Row(
                              children: [
                                Icon(Icons.check_circle, color: Colors.green[500], size: 24),
                                const SizedBox(width: 12),
                                const Text('Thank You'),
                              ],
                            ),
                            content: const Text(
                              'Your report has been submitted successfully. We appreciate your feedback.',
                              style: TextStyle(fontSize: 15, height: 1.4),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: Text(
                                  'OK',
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyan,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: Colors.grey[300],
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.send_rounded, size: 20),
                          const SizedBox(width: 10),
                          Text(
                            'Submit Report',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }



  Widget buildProductCarousel(BuildContext context, Product product) {
    // Using ValueNotifier for better state management
    final ValueNotifier<int> currentIndex = ValueNotifier<int>(0);
    final List<String> allImages = [];

    // Process thumbnail image
    if (product.thumbnailImage != null && product.thumbnailImage!.isNotEmpty) {
      allImages.add("https://admire.net.in/${product.thumbnailImage!.trim()}");
    }

    // Process other images with more robust error handling
    if (product.otherImages != null && product.otherImages!.isNotEmpty) {
      try {
        final otherImagesList = jsonDecode(product.otherImages!) as List<
            dynamic>;
        for (var image in otherImagesList) {
          if (image
              .toString()
              .isNotEmpty) {
            allImages.add("https://admire.net.in/${image.toString().trim()}");
          }
        }
      } catch (e) {
        final otherImagesSplit = product.otherImages!.split(',');
        for (var image in otherImagesSplit) {
          if (image
              .trim()
              .isNotEmpty) {
            allImages.add("https://admire.net.in/${image.trim()}");
          }
        }
      }
    }

    // Create YouTube thumbnail with better visuals
    Widget? youtubeThumbnail;
    if (product.you_tube_link != null && product.you_tube_link!.isNotEmpty) {
      final videoUri = Uri.tryParse(product.you_tube_link!);
      String? videoId = videoUri?.queryParameters['v'] ??
          (videoUri?.pathSegments.isNotEmpty == true ? videoUri?.pathSegments
              .last : null);

      if (videoId != null) {
        final thumbnailUrl = 'https://img.youtube.com/vi/$videoId/maxresdefault.jpg';
        youtubeThumbnail = GestureDetector(
          onTap: () async {
            final url = Uri.parse(product.you_tube_link!);
            if (await canLaunchUrl(url)) {
              await launchUrl(url, mode: LaunchMode.externalApplication);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Could not open video'))
              );
            }
          },
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: thumbnailUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => ShimmerLoading(),
                errorWidget: (context, url, error) =>
                const Center(
                  child: Icon(Icons.error_outline, size: 40, color: Colors.red),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.2),
                      Colors.black.withOpacity(0.4),
                    ],
                  ),
                ),
              ),
              Center(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.8),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                      Icons.play_arrow, size: 40, color: Colors.white),
                ),
              ),
            ],
          ),
        );
      }
    }

    // Create image widgets with improved loading and error handling
    final imageWidgets = [
      if (youtubeThumbnail != null) youtubeThumbnail,
      ...allImages.map((imageUrl) =>
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
              placeholder: (context, url) => ShimmerLoading(),
              errorWidget: (context, url, error) =>
                  Container(
                    color: Colors.grey[200],
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.broken_image_rounded, size: 40,
                            color: Colors.grey[400]),
                        const SizedBox(height: 8),
                        Text(
                          'Image not available',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
            ),
          )),
    ];

    // If no images available, show an elegant placeholder
    if (imageWidgets.isEmpty) {
      imageWidgets.add(
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.photo_library_outlined, size: 60,
                  color: Colors.grey[400]),
              const SizedBox(height: 12),
              Text(
                'No images available',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ValueListenableBuilder<int>(
        valueListenable: currentIndex,
        builder: (context, index, _) {
          return Container(
            height: 350,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Carousel with improved settings
                CarouselSlider(
                  options: CarouselOptions(
                    height: 350,
                    viewportFraction: 0.95,
                    enlargeCenterPage: true,
                    enableInfiniteScroll: imageWidgets.length > 1,
                    autoPlay: imageWidgets.length > 1,
                    autoPlayInterval: const Duration(seconds: 4),
                    autoPlayAnimationDuration: const Duration(
                        milliseconds: 800),
                    autoPlayCurve: Curves.fastOutSlowIn,
                    onPageChanged: (idx, _) => currentIndex.value = idx,
                  ),
                  items: imageWidgets,
                ),

                // Back button with improved UI
                Positioned(
                  top: 16,
                  left: 16,
                  child: SafeArea(
                    child: Material(
                      elevation: 4,
                      borderRadius: BorderRadius.circular(30),
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(30),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Icon(Icons.arrow_back_rounded, size: 22,
                              color: Colors.black87),
                        ),
                      ),
                    ),
                  ),
                ),

                // Action buttons with better layout and animations
                Positioned(
                  top: 16,
                  right: 16,
                  child: SafeArea(
                    child: Row(
                      children: [
                        // Favorite button

                        const SizedBox(width: 12),
                        // Share button
                        Material(
                          elevation: 4,
                          borderRadius: BorderRadius.circular(30),
                          child: InkWell(
                            onTap: () {
                              // Get the product ID (you would need to pass this from your product data)
                              final String productId = '123'; // Replace with your actual product ID variable

                              // Construct the full URL
                              final String shareUrl = 'https://admire.net.in/api/get-product-detail?product_id=${widget.productId}';

                              // Launch the share dialog
                              Share.share(
                                'Check out this amazing product! $shareUrl',
                                subject: 'Product from Admire',
                              );
                            },
                            borderRadius: BorderRadius.circular(30),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.9),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: const Icon(Icons.share_rounded, size: 22, color: Colors.black87),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Enhanced product title display
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                          Colors.black.withOpacity(0.9),
                        ],
                      ),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          product.productTitle ?? 'Product Details',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.2,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),

                        const SizedBox(height: 12),
                        // Image indicators with animation
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: imageWidgets
                                .asMap()
                                .entries
                                .map((entry) {
                              return Container(
                                width: currentIndex.value == entry.key
                                    ? 18.0
                                    : 8.0,
                                height: 8.0,
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 3.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: currentIndex.value == entry.key
                                      ? Colors.cyan
                                      : Colors.white.withOpacity(0.5),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),


              ],
            ),
          );
        }
    );
  }



  Widget _buildProductHeader(Product product) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        product.productTitle ?? 'No Title',
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildPriceAndAvailability(Product product) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                "${"₹"+product.productPrice.toString() ?? 'N/A'}",
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.cyan,
                ),
              ),
              const SizedBox(width: 4),

            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(Icons.check_circle, size: 16, color: Colors.green[700]),
                const SizedBox(width: 4),
                Text(
                  'Available',
                  style: TextStyle(color: Colors.green[700], fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: Colors.grey[300],
      thickness: 1,
      indent: 16,
      endIndent: 16,
    );
  }

  Widget _buildDetailsSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(fontSize: 16, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryInfo(Product product) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Category Information',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.category, 'Category', product.categoryName ?? 'Not available'),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.subdirectory_arrow_right, 'Subcategory', product.subCategoryName ?? 'Not available'),
        ],
      ),
    );
  }

  Widget _buildLocationInfo(Product product) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Location',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.location_city, 'City', product.cityName ?? 'Not available'),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.map, 'State', product.stateName ?? 'Not available'),
        ],
      ),
    );
  }

  Widget _buildSellerInfo(Product product) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Seller Information',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.person, 'Seller', product.userName ?? 'Unknown'),
          if (product.phoneNumber != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: _buildInfoRow(Icons.phone, 'Phone', product.phoneNumber ?? 'Not available'),
            ),
        ],
      ),
    );
  }

  Widget _buildAdditionalInfo(Product product) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Additional Information',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.tag, 'Product ID', product.productId ?? 'Not available'),
          const SizedBox(height: 8),
          _buildInfoRow(
            Icons.schedule,
            'Posted On',
            product.createdAt != null
                ? _formatDate(product.createdAt!)
                : 'Not available',
          ),
          if (product.updatedAt != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: _buildInfoRow(
                Icons.update,
                'Last Updated',
                _formatDate(product.updatedAt!),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  Widget _buildBottomActions(BuildContext context, Product product) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: OutlinedButton.icon(
              onPressed: () {
                Get.to(EditProductScreen(
                  subCategoryId:widget.subCategoryId.toString(),
                  categoryId:product.categoryId.toString(),
                  productId:widget.productId,
                ),);

                print("${product.subCategoryId.toString()}${product.categoryId.toString()}${widget.productId}");

                print("${widget.mainProductId}");
              },

              icon: const Icon(Icons.edit,color: Colors.blue,),
              label: const Text('Edit',style: TextStyle(color: Colors.blue),),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),

        ],
      ),
    );
  }

  Widget _buildCustomFieldInfo(Product product) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Custom Fields Information',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.category, 'Category',
              product.categoryName ?? 'Not available'),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.subdirectory_arrow_right, 'Subcategory',
              product.subCategoryName ?? 'Not available'),
          const SizedBox(height: 16),
          if (product.customFieldsDetails != null &&
              product.customFieldsDetails!.isNotEmpty)
            ...product.customFieldsDetails!.map((field) =>
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (field.image != null && field.image!.isNotEmpty)
                        Container(
                          width: 60,
                          height: 60,
                          margin: const EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: NetworkImage(
                                  "https://admire.net.in/" + field.image!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              field.name ?? 'Field',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(field.value ?? 'Not available'),
                          ],
                        ),
                      ),
                    ],
                  ),
                )),
        ],
      ),
    );
  }

  Widget _buildRatingsReviewsSection(BuildContext context, Product product) {
    final textTheme = Theme.of(context).textTheme;
    final apiProvider = Provider.of<ApiProvider>(context);
    final reviews = apiProvider.reviews;

    // Count reviews for rating summary
    Map<int, int> ratingCounts = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
    for (var r in reviews) {
      int roundedRating = r.rating.round();
      if (ratingCounts.containsKey(roundedRating)) {
        ratingCounts[roundedRating] = ratingCounts[roundedRating]! + 1;
      }
    }

    double averageRating = reviews.isNotEmpty
        ? reviews.map((r) => r.rating).reduce((a, b) => a + b) / reviews.length
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        averageRating.toStringAsFixed(1),
                        style: textTheme.headlineLarge,
                      ),
                      const Padding(
                        padding: EdgeInsets.only(left: 4),
                        child: Icon(Icons.star, color: Colors.amber, size: 36),
                      ),
                    ],
                  ),
                  Text("${reviews.length} Ratings", style: textTheme.bodySmall),
                  Text("${reviews.length} Reviews", style: textTheme.bodySmall),
                ],
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  children: List.generate(5, (index) {
                    final rating = 5 - index;
                    final count = ratingCounts[rating] ?? 0;
                    return _buildRatingBar(context, rating, count);
                  }),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text("Reviews", style: textTheme.titleLarge),
          const SizedBox(height: 12),
          ...reviews.map((review) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildReviewItem(
              context,
              userName: review.userName,
              rating: review.rating.round(),
              comment: review.review,
              date: review.createdAt.toLocal().toString().split(' ')[0],
            ),
          )),
        ],
      ),
    );
  }


  Widget _buildRatingBar(BuildContext context, int rating, int count) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text("$rating", style: textTheme.labelMedium),
          const Padding(
            padding: EdgeInsets.only(left: 4),
            child: Icon(Icons.star, color: Colors.amber, size: 14),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: count > 0 ? (rating == 5 || rating == 3 ? 0.6 : 0) : 0,
                backgroundColor: Colors.grey[200],
                color: Colors.green,
                minHeight: 8,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text("$count", style: textTheme.labelMedium),
        ],
      ),
    );
  }

  Widget _buildReviewItem(
      BuildContext context, {
        required String userName,
        required int rating,
        required String comment,
        required String date,
      }) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(userName, style: textTheme.titleMedium),
              Text(date, style: textTheme.labelMedium),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: List.generate(
              5,
                  (index) => Icon(
                index < rating ? Icons.star : Icons.star_border,
                color: Colors.amber,
                size: 16,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(comment, style: textTheme.bodyMedium),
        ],
      ),
    );
  }

  Widget _buildReviewDialog(BuildContext context, int productId) {
    final apiProvider = Provider.of<ApiProvider>(context, listen: false);
    final TextEditingController reviewController = TextEditingController();
    double rating = 0;

    return StatefulBuilder(
      builder: (context, setState) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text('Rate Product'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RatingBar.builder(
                  initialRating: 0,
                  minRating: 1,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                  itemBuilder: (context, _) => const Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),
                  onRatingUpdate: (value) {
                    setState(() => rating = value);
                  },
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: reviewController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'Write your review...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                await apiProvider.sendReview(
                  productId: productId,
                  rating: rating,
                  review: reviewController.text.trim(),
                );
                Navigator.of(context).pop();
              },
              child: const Text('Submit'),
            ),
          ],
        );
      },
    );
  }

}