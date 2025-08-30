import 'package:flutter/material.dart';
import '../../../cors/themes/app_colors.dart';

class UserCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String subtitle;
  final bool showBellIcon;
  final VoidCallback? onTap;

  const UserCard({
    super.key,
    required this.imageUrl,
    required this.name,
    this.subtitle = 'Profil anschauen',
    this.showBellIcon = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: AppColors.cardBackground, // Updated to use AppColors
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: AppColors.textColor.withOpacity(0.05), // Updated shadow color
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // User Avatar
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(imageUrl),
              backgroundColor: Colors.grey[200], // Kept as is; no matching AppColors
              onBackgroundImageError: (exception, stackTrace) {
                debugPrint('Error loading image: $exception');
              },
            ),
            const SizedBox(width: 16.0),
            // Name and Subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor, // Updated to use AppColors
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textColor.withOpacity(0.6), // Approximates Colors.grey[600]
                    ),
                  ),
                ],
              ),
            ),
            // Optional Bell Icon
            if (showBellIcon)
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Icon(
                  Icons.notifications_none,
                  color: AppColors.textColor.withOpacity(0.54), // Approximates Colors.black54
                  size: 24,
                ),
              ),
          ],
        ),
      ),
    );
  }
}