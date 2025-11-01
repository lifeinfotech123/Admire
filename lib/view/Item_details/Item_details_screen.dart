import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:olx_india/components/main_app_button.dart';
import 'package:olx_india/view/dashboard/chat_screen.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import '../../model/product_detail_model.dart';
import '../../provider/api_provider.dart';
import '../../provider/category_provider/category_provider.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../resources/color.dart';

class ItemDetailsScreen extends StatefulWidget {
  final String productId;
  final String mainProductId;

  const ItemDetailsScreen({
    super.key,
    required this.productId, required this.mainProductId,
  });

  @override
  _ItemDetailsScreenState createState() => _ItemDetailsScreenState();
}

class _ItemDetailsScreenState extends State<ItemDetailsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<CategoryProvider>(context, listen: false).fetchProductDetails(widget.mainProductId);
      _initialize();
      Provider.of<ApiProvider>(context, listen: false).fetchReportReasons();
    });
    setState(() {
      _initialize();
    });
  }

  String Id = '';

  Future<void> _initialize() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    Id = prefs.getInt('user_id')?.toString() ??
        ''; // Use getString instead of get
    print("zaidId" + Id);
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
                    buildProductCarousel (context, product),
                    // _buildProductHeader(product),
                    _buildDetailsSection("Price", "₹"+product.productPrice.toString()),
                    _buildDivider(),
                    _buildDetailsSection("Description",
                        product.productDescription ?? 'No description available'),
                    _buildDivider(),
                    _buildCategoryInfo(product),
                    _buildCustomFieldInfo(product),
                    _buildDivider(),
                    _buildLocationInfo(product),
                    _buildDivider(),
                    _buildRatingsReviewsSection(context, product),
                    _buildSellerInfo(product),
                    _buildDivider(),
                    _buildAdditionalInfo(product),
                    _buildReportSection(context, product),
                    _buildVedioSection(context, product),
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
            return const SizedBox
                .shrink(); // Return an empty widget if product is null
          }
          return _buildBottomActions(context, product);
        },
      ),

    );
  }


  Widget _buildAppBar(BuildContext context, Product product) {
    Widget? mediaWidget;

    // Thumbnail image
    if (product.thumbnailImage != null && product.thumbnailImage!.isNotEmpty) {
      final thumbnailUrl = "https://admire.net.in/${product.thumbnailImage!
          .trim()}";
      mediaWidget = Image.network(
        thumbnailUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (context, error, stackTrace) =>
            Container(
              color: Colors.grey[300],
              child: const Icon(Icons.image_not_supported, size: 50),
            ),
      );
    }

    // YouTube preview
    if (product.you_tube_link != null && product.you_tube_link!.isNotEmpty) {
      final videoUri = Uri.tryParse(product.you_tube_link!);
      String? videoId;

      if (videoUri != null) {
        videoId = videoUri.queryParameters['v'] ?? videoUri.pathSegments.last;
      }

      if (videoId != null) {
        final thumbnailUrl = 'https://img.youtube.com/vi/$videoId/0.jpg';
        mediaWidget = GestureDetector(
          onTap: () async {
            final url = Uri.parse(product.you_tube_link!);
            if (await canLaunchUrl(url)) {
              await launchUrl(url, mode: LaunchMode.externalApplication);
            }
          },
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                thumbnailUrl,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
              const Center(
                child: Icon(
                    Icons.play_circle_fill, size: 64, color: Colors.white),
              ),
            ],
          ),
        );
      }
    }

    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: Colors.cyan,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          product.productTitle ?? 'Product Details',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            shadows: [Shadow(color: Colors.black45, blurRadius: 2)],
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            mediaWidget ?? Container(color: Colors.grey[300]),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.7),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.share, color: Colors.white),
          onPressed: () {
            // Share functionality
          },
        ),

      ],
    );
  }


  Widget _buildProductHeader(Product product) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product title with better typography
          Text(
            product.productTitle ?? 'No Title',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
              height: 1.2,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),

          // Price row with more appealing design
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.light
                      ? AppColors.cyan.withOpacity(0.1)
                      : AppColors.cyan.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '₹${product.productPrice}',
                  style: TextStyle(
                    color: Theme.of(context).brightness == Brightness.light
                        ? AppColors.cyan
                        : AppColors.cyan,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              // Optional rating indicator
            ],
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
          _buildInfoRow(Icons.category, 'Category',
              product.categoryName ?? 'Not available'),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.subdirectory_arrow_right, 'Subcategory',
              product.subCategoryName ?? 'Not available'),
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
          _buildInfoRow(
              Icons.location_city, 'City', product.cityName ?? 'Not available'),
          const SizedBox(height: 8),
          _buildInfoRow(
              Icons.map, 'State', product.stateName ?? 'Not available'),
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
              child: _buildInfoRow(
                  Icons.phone, 'Phone', product.phoneNumber ?? 'Not available'),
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
          _buildInfoRow(Icons.tag, 'Product ID',
              product.id.toString() ?? 'Not available'),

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
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final iconColor = theme.iconTheme.color;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: theme.cardColor,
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
                String senderId = Id;
                String receiverId = product.userId.toString();

                print("receiverId" + senderId);
                print(receiverId);

                if (senderId == receiverId) {
                  Get.dialog(
                    AlertDialog(
                      title: Text('Invalid Action'),
                      content: Text('You cannot send a message to yourself.'),
                      actions: [
                        TextButton(
                          onPressed: () => Get.back(),
                          child: Text('OK'),
                        ),
                      ],
                    ),
                  );
                } else {
                  Get.to(
                    ChatScreen(
                      senderId: senderId,
                      receiverId: receiverId,
                      receiverName: product.userName.toString(),
                    ),
                  );
                }
              },

              icon: Icon(Icons.chat, color: iconColor),
              label: Text('Chat', style: textTheme.bodyLarge),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                side: BorderSide(color: iconColor ?? Colors.black),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 1,
            child: MainAppButton(
              onPressed: () async {
                final phoneNumber = product.phoneNumber;
                final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
                if (await canLaunchUrl(phoneUri)) {
                  await launchUrl(phoneUri);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Could not launch phone dialer')),
                  );
                }
              },
              title: 'Call',
            ),
          )

        ],
      ),
    );
  }


  Widget _buildRatingsReviewsSection(BuildContext context, Product product) {
    final textTheme = Theme
        .of(context)
        .textTheme;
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
        color: Theme
            .of(context)
            .cardColor,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Ratings & Reviews", style: textTheme.bodyMedium),
              OutlinedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) =>
                        _buildReviewDialog(context, product.id!.toInt()),
                  );
                },
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text("Rate Product"),
              ),
            ],
          ),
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
          ...reviews.map((review) =>
              Padding(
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
    final textTheme = Theme
        .of(context)
        .textTheme;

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

  Widget _buildReviewItem(BuildContext context, {
    required String userName,
    required int rating,
    required String comment,
    required String date,
  }) {
    final textTheme = Theme
        .of(context)
        .textTheme;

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
                  (index) =>
                  Icon(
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
    bool isSubmitting = false;

    return StatefulBuilder(
      builder: (context, setState) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 8,
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Row(
                  children: [
                    const Icon(Icons.rate_review, color: Colors.blue),
                    const SizedBox(width: 10),
                    Text(
                      'Rate Product',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade800,
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),

                // Rating section
                Text(
                  'How would you rate this product?',
                  style: Theme.of(context).textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                RatingBar.builder(
                  initialRating: 0,
                  minRating: 1,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemSize: 36,
                  unratedColor: Colors.grey.shade300,
                  itemPadding: const EdgeInsets.symmetric(horizontal: 2.0),
                  itemBuilder: (context, _) => const Icon(
                    Icons.star_rounded,
                    color: Colors.amber,
                  ),
                  onRatingUpdate: (value) {
                    setState(() => rating = value);
                  },
                ),
                const SizedBox(height: 5),
                Text(
                  rating > 0 ? '${rating.toStringAsFixed(1)} / 5.0' : 'Tap to rate',
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 20),

                // Review section
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Your review:',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: reviewController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Share your experience with this product...',
                    hintStyle: TextStyle(color: Colors.grey.shade400),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.blue.shade400, width: 2),
                    ),
                    contentPadding: const EdgeInsets.all(16),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                ),

                const SizedBox(height: 24),

                // Action buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: isSubmitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.grey.shade700,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: isSubmitting
                          ? null
                          : () async {
                        if (rating == 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please select a rating'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                          return;
                        }

                        setState(() => isSubmitting = true);

                        try {
                          await apiProvider.sendReview(
                            productId: productId,
                            rating: rating,
                            review: reviewController.text.trim(),
                          );

                          // Show success feedback before closing
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Review submitted successfully!'),
                                backgroundColor: Colors.green,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            Navigator.of(context).pop();
                          }
                        } catch (e) {
                          setState(() => isSubmitting = false);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Failed to submit review: ${e.toString()}'),
                                backgroundColor: Colors.red,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: isSubmitting
                          ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                          : const Text('Submit Review'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildReportSection(BuildContext context, Product product) {
    return Consumer<ApiProvider>(
      builder: (context, apiProvider, child) {
        // Check if data is loading
        if (apiProvider.isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 30),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final reportReasons = apiProvider.getReportModel?.reportReasons ?? [];

        // If no report reasons are available
        if (reportReasons.isEmpty) {
          return Card(
            elevation: 2,
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: const [
                  Icon(Icons.info_outline, color: Colors.orange),
                  SizedBox(width: 12),
                  Text(
                    'No report reasons available',
                    style: TextStyle(fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
          );
        }

        return Card(
          elevation: 3,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.flag_outlined, color: Colors.red),
                    SizedBox(width: 12),
                    Text(
                      'Report an Issue',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Did you find any problem with this item?',
                  style: TextStyle(fontSize: 15),
                ),
                const SizedBox(height: 12),

                // Styled dropdown for report reasons
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      isExpanded: true,
                      icon: const Icon(Icons.keyboard_arrow_down),
                      value: _selectedReasonId,
                      hint: const Text('Select a reason'),
                      items: reportReasons.map((reason) {
                        return DropdownMenuItem<int>(
                          value: reason.id,
                          child: Text(
                            reason.reportReasonDescription ?? "Unknown Reason",
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 14),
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
                ),

                const SizedBox(height: 24),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 2,
                    ),
                    onPressed: _selectedReasonId != null
                        ? () {
                      // Show loading indicator
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) =>
                        const Center(
                          child: CircularProgressIndicator(),
                        ),
                      );

                      // Send report
                      apiProvider.sendReport(
                        context,
                        widget.productId.toString(),
                        _selectedReasonId.toString(),
                      ).then((_) {
                        // Close loading dialog
                        Navigator.pop(context);

                        // Show success message
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Row(
                              children: const [
                                Icon(Icons.check_circle, color: Colors.white),
                                SizedBox(width: 12),
                                Text('Report sent successfully!'),
                              ],
                            ),
                            backgroundColor: Colors.green.shade700,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        );
                      });
                    }
                        : null, // Disable button if no reason selected
                    child: const Text(
                      'Submit Report',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildVedioSection(BuildContext context, Product product) {
    if (product.you_tube_link == null || product.you_tube_link!.isEmpty) {
      return const SizedBox.shrink();
    }

    Uri? videoUri = Uri.tryParse(product.you_tube_link!);
    String? videoId;

    if (videoUri != null) {
      videoId = videoUri.queryParameters['v'] ?? videoUri.pathSegments.last;
    }

    if (videoId == null || videoId.isEmpty) {
      return const SizedBox.shrink();
    }

    final thumbnailUrl = 'https://img.youtube.com/vi/$videoId/0.jpg';

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GestureDetector(
        onTap: () async {
          final url = Uri.parse(product.you_tube_link!);
          if (await canLaunchUrl(url)) {
            await launchUrl(url, mode: LaunchMode.externalApplication);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Could not launch video")),
            );
          }
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Watch Video',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Stack(
              children: [
                Image.network(
                  thumbnailUrl,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                const Positioned.fill(
                  child: Center(
                    child: Icon(
                        Icons.play_circle_fill, size: 64, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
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
        final otherImagesList = jsonDecode(product.otherImages!) as List<dynamic>;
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


                              final String shareUrl = 'https://admire.net.in/api/get-product-detail?product_id=${widget.mainProductId}';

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


}





class ShimmerLoading extends StatelessWidget {
  const ShimmerLoading({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        color: Colors.white,
      ),
    );
  }
}