
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../cors/routes/routes_name.dart';
import '../../../cors/themes/app_colors.dart';
import '../../../models/favorite_restirent_model.dart';
import '../../../view_models/favorite_resturent_provider.dart';
import '../../../view_models/restaurant_details_provider.dart';

class FavoriteCard extends StatelessWidget {
  final FavoriteResturentModel item;

  const FavoriteCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 100,
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.0),
                image: DecorationImage(
                  image: NetworkImage(
                    item.images?.first ?? 'https://via.placeholder.com/200',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: item.images?.first == null || item.images!.first.isEmpty
                  ? const Icon(Icons.broken_image, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 16.0),
            // Right side: Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name ?? 'Unknown Restaurant',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  // Rating bar and number
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4.0),
                          child: LinearProgressIndicator(
                            value: (item.michelinStars ?? 0) / 5.0,
                            backgroundColor: Colors.white.withOpacity(0.3),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              AppColors.background,
                            ),
                            minHeight: 20.0,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                        (item.michelinStars ?? 0).toStringAsFixed(1),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  GestureDetector(
                    onTap: () async {
                      print('Details anzeigen for ${item.name}');
                      await context.read<FavoriteRestaurantProvider>().setFavoriteRestaurant(item);
                      await context.read<RestaurantDetailsProvider>().getFavoriteRestaurantDetails(item.id.toString());
                      Navigator.pushNamed(
                        context,
                        RouteName.restaurantDetailScreen,
                      );
                    },
                    child: const Text(
                      'Details anzeigen',
                      style: TextStyle(
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, RouteName.chatScreen);
                      print('Chat sichten for ${item.name}');
                    },
                    child: const Text(
                      'Chat sichten',
                      style: TextStyle(
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}