import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/api_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
class MyReviewScreen extends StatelessWidget {
  const MyReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return ChangeNotifierProvider(
      create: (_) => ApiProvider()..getMyReviews(),
      child: Scaffold(
        appBar: AppBar(
          iconTheme: theme.iconTheme,
          elevation: 2,
          title: Text(
            "My Reviews",
            style: theme.appBarTheme.titleTextStyle,
          ),
          backgroundColor:Colors.cyan,
        ),
        body: Consumer<ApiProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF0097A7),
                  strokeWidth: 3.0,
                ),
              );
            }

            final reviews = provider.myReviewsModel?.reviews ?? [];

            if (reviews.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.rate_review_outlined,
                      size: 80,
                      color: theme.iconTheme.color?.withOpacity(0.2),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "No reviews yet",
                      style: textTheme.titleMedium?.copyWith(
                        color: theme.iconTheme.color?.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Your product reviews will appear here",
                      style: textTheme.bodySmall?.copyWith(
                        color: theme.iconTheme.color?.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: reviews.length,
              itemBuilder: (context, index) {
                final review = reviews[index];
                String formattedDate = '-';
                if (review.createdAt != null && review.createdAt!.isNotEmpty) {
                  try {
                    final date = DateTime.parse(review.createdAt!);
                    formattedDate = DateFormat('MMM d, yyyy').format(date);
                  } catch (_) {
                    formattedDate = review.createdAt!;
                  }
                }

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: theme.cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        spreadRadius: 1,
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(color: Colors.cyan),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  review.productTitle ?? 'Product',
                                  style: textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                formattedDate,
                                style: textTheme.bodySmall?.copyWith(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.star, size: 16, color: Colors.amber),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${review.rating ?? 0}/5',
                                    style: textTheme.bodyMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: theme.iconTheme.color?.withOpacity(0.7),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 12),

                              if (review.review != null && review.review!.isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: theme.canvasColor,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.grey.withOpacity(0.1)),
                                  ),
                                  child: Text(
                                    review.review!,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: theme.textTheme.bodyMedium?.color,
                                      height: 1.4,
                                    ),
                                  ),
                                ),

                              const SizedBox(height: 12),

                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: theme.iconTheme.color?.withOpacity(0.2),
                                    child: Text(
                                      (review.userName?.isNotEmpty == true)
                                          ? review.userName![0].toUpperCase()
                                          : 'A',
                                      style: textTheme.bodySmall?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: theme.iconTheme.color,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    review.userName ?? 'Anonymous',
                                    style: textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: theme.iconTheme.color,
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
          },
        ),
      ),
    );
  }
}
