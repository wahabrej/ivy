import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/view/widget/custom_secondary_app_bar.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../cors/routes/routes_name.dart';
import '../../cors/themes/app_colors.dart';
import '../../view_models/restaurant_details_provider.dart';
import '../widget/custom_app_bar.dart';
import '../widget/custom_drawer.dart';

class RestaurantDetailScreen extends StatelessWidget {
  const RestaurantDetailScreen({super.key});

  Future<void> redirectToUrlInChrome(String url) async {
    // Check if we can launch the URL
    final Uri uri = Uri.parse(url);

    // Android-specific code to launch in Chrome
    if (await canLaunchUrl(uri)) {
      // Opening URL in Chrome on Android
      if (Platform.isAndroid) {
        final chromeUri = Uri.parse("googlechrome://navigate?url=$url");  // Scheme to open in Chrome
        if (await canLaunchUrl(chromeUri)) {
          await launchUrl(chromeUri); // Launch in Chrome
        } else {
          // Fallback to the default browser if Chrome is not installed
          await launchUrl(uri);
        }
      } else {
        // For other platforms, simply open the URL
        await launchUrl(uri);
      }
    } else {
      throw 'Could not launch $url';
    }
  }


  @override
  Widget build(BuildContext context) {
    final item = context.watch<RestaurantDetailsProvider>().favoriteRestaurants;
    final scaffoldKey = GlobalKey<ScaffoldState>();

    // Check if 'item' is null before proceeding with the widget build.
    if (item.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    // Safe check for image
    String? imageUrl = item.first.favoriteResturent.images != null
        ? item.first.favoriteResturent.images?.first
        : 'https://media.istockphoto.com/id/1457433817/photo/group-of-healthy-food-for-flexitarian-diet.jpg?s=612x612&w=0&k=20&c=v48RE0ZNWpMZOlSp13KdF1yFDmidorO2pZTu2Idmd3M='; // Default image

    return Scaffold(
      appBar: CustomSecondaryAppBar(scaffoldKey: scaffoldKey),
      drawer: CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 50.h),
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                        child: Image.network(
                          imageUrl!,  // Use the safe image URL
                          height: 250.h,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 250.h,
                              width: double.infinity,
                              color: Colors.grey,
                              child: Icon(
                                Icons.broken_image,
                                color: Colors.white,
                                size: 40.w,
                              ),
                            );
                          },
                        ),
                      ),
                      Positioned(
                        right: 16.w,
                        child: Container(
                          height: 40.h,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(8.r),
                              bottomRight: Radius.circular(8.r),
                            ),
                          ),
                          child: Icon(
                            Icons.star,
                            color: Colors.white,
                            size: 20.w,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Restaurant Name
                      Text(
                        item.first.favoriteResturent.name ?? 'Unbekannt',
                        style: TextStyle(
                          fontSize: 30.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      // Restaurant Description
                      Text(
                        item.first.favoriteResturent.description ?? 'Keine Beschreibung',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.black54,
                          height: 1.5,
                        ),
                      ),
                      SizedBox(height: 24.h),
                      // Ratings and Price Category
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Bewertungen',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Row(
                                children: [
                                  _buildStarRating(item.first.review.rating ?? 0),
                                  SizedBox(width: 12.w),
                                  Text(
                                    '${item.first.review.rating}/5',
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'Preiskategorie',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                item.first.favoriteResturent.priceRange ?? 'N/A',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),
                      // Score and Distance
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Score für dich',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      width: 180.w,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(4.0),
                                        child: LinearProgressIndicator(
                                          value: (item.first.review.rating ?? 0) / 5.0,
                                          backgroundColor: Colors.grey.withOpacity(0.2),
                                          valueColor: const AlwaysStoppedAnimation<Color>(
                                            AppColors.primary,
                                          ),
                                          minHeight: 20.0,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      (item.first.review.rating ?? 0).toStringAsFixed(1),
                                      style: const TextStyle(
                                        color: AppColors.primary,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'Entfernung',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                'Ca. 2 km',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),
                      // Gerichte (Dishes)
                      Text(
                        'Gerichte',
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      SizedBox(
                        height: 120.h,
                        child: item.first.favoriteResturent.menuItems!.isEmpty
                        ? Center(
                          child: Text('Keine Gerichte gefunden', style: TextStyle(color: Colors.black87, fontSize: 14.sp, fontWeight: FontWeight.w600),),
                        )
                        : ListView.builder(
                          itemCount: item.first.favoriteResturent.menuItems?.length ?? 0,
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return _buildDishCard(
                              'https://images.immediate.co.uk/production/volatile/sites/30/2020/08/chorizo-mozarella-gnocchi-bake-cropped-9ab73a3.jpg?quality=90&resize=700,636',
                              'Pasta',
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 24.h),
                      // Links
                      GestureDetector(
                        onTap: () {
                          print('Jetzt Speisekarte anschauen tapped');
                          String url = item.first.favoriteResturent.menuUrl[0];
                          redirectToUrlInChrome(url);
                        },
                        child: Text(
                          'Jetzt Speisekarte anschauen',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      GestureDetector(
                        onTap: () {
                          print('Tisch reservieren tapped');
                        },
                        child: Text(
                          'Tisch reservieren',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ],
              ),
            ),
            // Close button at top right
            Positioned(
              top: 0.h,
              right: 0.w,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close, color: Colors.white, size: 24.w),
                ),
              ),
            ),
            // Chat/Vote icon at bottom right
            Positioned(
              bottom: 8.h,
              right: 8.w,
              child: GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    RouteName.votingRestaurantScreen,
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10.w,
                        offset: Offset(0, 5.h),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Icons.chat_bubble_outline,
                        color: AppColors.primary,
                        size: 30.w,
                      ),
                      Text(
                        'Vote',
                        style: TextStyle(
                          fontSize: 8.sp,
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStarRating(int rating) {
    List<Widget> stars = [];
    for (int i = 1; i <= 5; i++) {
      stars.add(
        Icon(
          i <= rating ? Icons.star : Icons.star_border,
          color: AppColors.primary,
          size: 20.w,
        ),
      );
    }
    return Row(children: stars);
  }

  Widget _buildDishCard(String imageUrl, String dishName) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12.w),
          child: Image.network(
            imageUrl,
            width: 100.w,
            height: 90.h,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 100.w,
                height: 90.h,
                color: Colors.grey,
                child: Icon(
                  Icons.broken_image,
                  color: Colors.white,
                  size: 40.w,
                ),
              );
            },
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          dishName,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
