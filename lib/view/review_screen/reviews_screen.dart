import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../../cors/themes/app_colors.dart';
import '../../../view/widget/custom_secondary_app_bar.dart';
import '../../../view_models/review_user_provider.dart';

import '../../../models/review_user_model.dart';
import '../../../models/review_item/review_item.dart';
import '../home/widgets/review_card_widget.dart';
import '../widget/review_card.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  // Map backend model -> lightweight UI item
  ReviewItem _mapToReviewItem(ReviewUserModel review) {
    final r = review.restaurantDTO;
    final v = review.reviewDTO;

    return ReviewItem(
      backgroundImage:
          (r?.images != null && (r!.images!.isNotEmpty))
              ? r.images!.first
              : 'https://www.healthyfood.com/wp-content/uploads/2022/12/iStock-1208790371-e1671068949690-500x409.jpg',
      date: _formatDate(v?.createdAt),
      rating: (v?.rating ?? 0).toDouble(),
      reviewerImageUrl:
          review.userDTO?.profilePictureUrl ??
          'https://placehold.co/50x50/000000/ffffff?text=User',
      title: r?.name ?? 'Unknown Restaurant',
      location: 'Restaurant in ${r?.address?.city ?? 'Unknown'}',
      reviewText: v?.comment ?? 'No comment provided',
    );
  }

  String _formatDate(String? iso) {
    if (iso == null) return 'Unknown Date';
    try {
      final dt = DateTime.parse(iso);
      // Example: 29. August
      final formatter = DateFormat('d. MMMM', 'de_DE');
      return formatter.format(dt);
    } catch (_) {
      return 'Invalid Date';
    }
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return ChangeNotifierProvider(
      create: (_) => ReviewUserProvider()..fetchReviews(),
      child: Scaffold(
        appBar: CustomSecondaryAppBar(scaffoldKey: scaffoldKey),
        body: Consumer<ReviewUserProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (provider.errorMessage != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      provider.errorMessage!,
                      style: const TextStyle(color: Colors.red, fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: provider.fetchReviews,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            if (provider.reviews.isEmpty) {
              return const Center(
                child: Text(
                  'No reviews available',
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                ),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 12.0),
                  child: Center(
                    child: Text(
                      'Deine Bewertungen',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: provider.reviews.length,
                    itemBuilder: (context, index) {
                      final rawReview =
                          provider.reviews[index]; // ReviewUserModel
                      final uiItem = _mapToReviewItem(rawReview); // ReviewItem
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: ReviewCard(
                          item: uiItem,
                          review: rawReview, // pass original model for details
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
