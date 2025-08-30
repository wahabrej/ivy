import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/cors/themes/app_colors.dart';
import 'package:ivy/view_models/feed_story_provider.dart';
import 'package:provider/provider.dart';
import '../../../cors/constants/api_endpoints.dart';
import '../../../cors/routes/routes_name.dart';
import '../../../view_models/home_screen_provider.dart';

class CategoryWidget extends StatelessWidget {
  const CategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: SizedBox(
        height: 120.h,
        child: Consumer<HomeScreenProvider>(
          builder: (context, homeScreenProvider, child) {
            if (homeScreenProvider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (homeScreenProvider.errorMessage != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      homeScreenProvider.errorMessage!,
                      style: TextStyle(fontSize: 14.sp, color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10.h),
                    ElevatedButton(
                      onPressed: () => homeScreenProvider.getFeedStory(),
                      child: Text('Retry', style: TextStyle(fontSize: 14.sp)),
                    ),
                  ],
                ),
              );
            }

            final stories = homeScreenProvider.feedStories;
            if (stories.isEmpty) {
              return Center(
                child: Text(
                  'No stories available',
                  style: TextStyle(fontSize: 14.sp),
                ),
              );
            }

            return ListView.builder(
              padding: EdgeInsets.zero,
              scrollDirection: Axis.horizontal,
              itemCount: stories.length,
              itemBuilder: (context, index) {
                final category = stories[index];
                debugPrint("Rendering story: ${category.title}");
                debugPrint(
                  " using url image ${ApiEndpoints.baseUrl}${category.thumbnailUrl}",
                );

                return Padding(
                  padding: EdgeInsets.only(right: 25.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          GestureDetector(
                            onTap: () async {
                              await context.read<FeedStoryProvider>().getFeedStoryReelsByStoryId(category.id ?? 'food');
                              Navigator.pushNamed(
                                context,
                                RouteName.reelsScreen,
                                arguments: category,
                              );
                            },
                            child: ClipOval(
                              child: Image.network(
                                "${ApiEndpoints.baseUrl}${category.thumbnailUrl}",
                                fit: BoxFit.cover,
                                width: 70.w,
                                height: 70.h,
                                errorBuilder: (context, error, stackTrace) {
                                  return Image.asset(
                                    "assets/images/placeholder.png",
                                    fit: BoxFit.cover,
                                    width: 100.w,
                                    height: 100.h,
                                  );
                                },
                              ),
                            ),
                          ),

                          Positioned(
                            top: 0.h,
                            right: -10.w,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 5.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(5.r),
                              ),
                              child: Text(
                                'news',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 8.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        category.title ?? 'No Title',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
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
