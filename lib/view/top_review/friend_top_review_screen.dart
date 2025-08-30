import 'package:flutter/material.dart';
import 'package:ivy/cors/routes/routes_name.dart';
import 'package:ivy/view/widget/custom_secondary_app_bar.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../cors/constants/api_endpoints.dart';
import '../../cors/themes/app_colors.dart';
import '../../view_models/friend_review_top_provider.dart';

// ...imports stay same

class FriendTopReviewScreen extends StatelessWidget {
  const FriendTopReviewScreen({super.key});

  String _safeFormatDate(String? dateTimeString) {
    if (dateTimeString == null || dateTimeString.isEmpty) return '—';
    try {
      final dt = DateTime.parse(dateTimeString);
      return DateFormat('hh:mm a dd-MM-yy').format(dt);
    } catch (_) {
      return dateTimeString;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return ChangeNotifierProvider(
      create: (_) => FriendReviewTopProvider()..getFriendReviewTop(),
      child: Scaffold(
        appBar: CustomSecondaryAppBar(scaffoldKey: scaffoldKey),
        body: RefreshIndicator(
          onRefresh: () =>
              Provider.of<FriendReviewTopProvider>(context, listen: false)
                  .getFriendReviewTop(),
          child: Consumer<FriendReviewTopProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (provider.errorMessage != null) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(provider.errorMessage!, style: const TextStyle(color: Colors.red)),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => provider.getFriendReviewTop(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }
              if (provider.friendReviewTops.isEmpty) {
                return const Center(child: Text('No reviews available'));
              }

              return ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: provider.friendReviewTops.length,
                itemBuilder: (context, index) {
                  final review = provider.friendReviewTops[index];
                  final user = review.userDTO;
                  final reviewDTO = review.reviewDTO;
                  final restaurant = review.restaurantDTO;

                  final backgroundUrl = (restaurant?.images != null && (restaurant!.images!.isNotEmpty))
                      ? restaurant.images!.first
                      : 'https://placehold.co/1200x800/000000/FFFFFF?text=Restaurant';

                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouteName.topReviewResturentDetailScreen,
                          arguments: review,
                        );
                      },
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
                        elevation: 4,
                        child: Stack(
                          children: [
                            Image.network(
                              backgroundUrl,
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
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          _safeFormatDate(reviewDTO?.createdAt),
                                          style: const TextStyle(fontSize: 14, color: Colors.black54),
                                        ),
                                        _buildStarRating(reviewDTO?.rating ?? 0),
                                      ],
                                    ),
                                    const SizedBox(height: 8.0),
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 25,
                                          backgroundImage: (user?.profilePictureUrl != null &&
                                              user!.profilePictureUrl!.isNotEmpty)
                                              ? NetworkImage('${ApiEndpoints.baseUrl}${user.profilePictureUrl}')
                                              : null,
                                          child: (user?.profilePictureUrl == null || user!.profilePictureUrl!.isEmpty)
                                              ? Text(
                                            (('${user?.firstName ?? ''} ${user?.lastName ?? ''}').trim())
                                                .split(' ')
                                                .where((e) => e.isNotEmpty)
                                                .map((e) => e[0])
                                                .take(2)
                                                .join()
                                                .toUpperCase(),
                                            style: const TextStyle(color: Colors.white),
                                          )
                                              : null,
                                          backgroundColor: Colors.grey[400],
                                        ),
                                        const SizedBox(width: 12.0),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "${user?.firstName ?? ''} ${user?.lastName ?? ''}".trim(),
                                                style: const TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black87,
                                                ),
                                              ),
                                              if (restaurant?.address != null)
                                                Text(
                                                  '${restaurant?.address?.district ?? ''}'
                                                      '${(restaurant?.address?.district != null && restaurant?.address?.city != null) ? ', ' : ''}'
                                                      '${restaurant?.address?.city ?? ''}',
                                                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8.0),
                                    Text(
                                      reviewDTO?.comment ?? '',
                                      style: const TextStyle(fontSize: 16, color: Colors.black87),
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
            },
          ),
        ),
      ),
    );
  }

  Widget _buildStarRating(int rating) {
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          // change to your AppColors.primary if needed
          color: AppColors.primary,
          size: 20,
        );
      }),
    );
  }
}
