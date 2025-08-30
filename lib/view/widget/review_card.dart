import 'package:flutter/material.dart';
import '../../cors/routes/routes_name.dart';
import '../../cors/themes/app_colors.dart';
import '../../models/review_item/review_item.dart';
import '../../models/review_user_model.dart';

class ReviewCard extends StatelessWidget {
  final ReviewItem item;
  final ReviewUserModel review;

  const ReviewCard({
    super.key,
    required this.item,
    required this.review,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          RouteName.reviewDetailScreen, // 👈 navigate to detail
          arguments: review,            // 👈 pass full model
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
        elevation: 4,
        child: Stack(
          children: [
            // Background image
            Image.network(
              item.backgroundImage,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 300,
                width: double.infinity,
                color: Colors.grey,
                child: const Icon(Icons.broken_image, color: Colors.white),
              ),
            ),

            // Info overlay
            Positioned(
              bottom: 16.0,
              left: 16.0,
              right: 16.0,
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F0E6),
                  borderRadius: BorderRadius.circular(12.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // date + rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item.date, style: const TextStyle(fontSize: 14, color: Colors.black54)),
                        _buildStarRating(item.rating),
                      ],
                    ),
                    const SizedBox(height: 8.0),

                    // title + location
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      item.location,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 8.0),

                    // review text
                    Text(
                      item.reviewText,
                      style: const TextStyle(fontSize: 16, color: Colors.black87),
                      maxLines: 3,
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
  }

  Widget _buildStarRating(double rating) {
    final whole = rating.floor(); // show filled stars for integer part
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < whole ? Icons.star : Icons.star_border,
          color: AppColors.primary,
          size: 20,
        );
      }),
    );
  }
}
