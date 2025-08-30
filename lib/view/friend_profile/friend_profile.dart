import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';

import '../../cors/constants/api_endpoints.dart';
import '../../view_models/friend_profile_detail_provider.dart';
import '../widget/custom_app_bar.dart';
import '../widget/custom_drawer.dart';

class FriendProfileScreen extends StatelessWidget {
  final int? friendId;
  const FriendProfileScreen({super.key, this.friendId});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;

    // Use the passed friendId or fallback to the one passed in the constructor
    final int? id = friendId ?? args?['friendId'] as int?;

    // If friendId is still null, you can return an error or a fallback screen
    if (id == null) {
      return Scaffold(
        body: Center(child: Text("Friend ID is missing. Please try again.")),
      );
    }

    debugPrint('Friend ID: $id');

    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    return ChangeNotifierProvider(
      create:
          (_) =>
              FriendProfileDetailProvider()..fetchFriendProfileDetail(
                id.toString(),
              ), // Ensure non-null id here
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: const Color(0xffF9F9F9),
        appBar: CustomAppBar(scaffoldKey: scaffoldKey),
        drawer: const CustomDrawer(),
        body: Consumer<FriendProfileDetailProvider>(
          builder: (context, provider, child) {
            final profile = provider.friendProfileDetail;

            if (profile == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Interests Section
                  if (profile.interests != null &&
                      profile.interests!.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Text(
                        //   "Interests",
                        //   style: TextStyle(
                        //     fontSize: 18.sp,
                        //     fontWeight: FontWeight.bold,
                        //   ),
                        // ),
                        // SizedBox(height: 8.h),
                        // Wrap(
                        //   spacing: 8.w,
                        //   runSpacing: 8.h,
                        //   children: profile.interests!
                        //       .map(
                        //         (interest) => Chip(label: Text(interest.toString())),
                        //   )
                        //       .toList(),
                        // ),
                        SizedBox(height: 20.h),
                      ],
                    ),

                  // Reviews Section
                  if (profile.reviews != null && profile.reviews!.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Deine Freunde",
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: profile.reviews!.length,
                          separatorBuilder: (_, __) => Divider(height: 16.h),
                          itemBuilder: (context, index) {
                            final review = profile.reviews![index];
                            final restaurant = review.restaurantDTO;

                            return Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(12.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Reviewer Info
                                    ListTile(
                                      contentPadding: EdgeInsets.zero,
                                      leading: CircleAvatar(
                                        backgroundImage:
                                            review.userDTO?.profilePictureUrl !=
                                                    null
                                                ? NetworkImage(
                                                  "${ApiEndpoints.baseUrl}${review.userDTO!.profilePictureUrl!}",
                                                )
                                                : const AssetImage(
                                                      "assets/images/placeholder.png",
                                                    )
                                                    as ImageProvider,
                                      ),
                                      title: Text(
                                        review.userDTO?.firstName ??
                                            'Anonymous',
                                      ),
                                      subtitle: Row(
                                        children: List.generate(
                                          review.reviewDTO?.rating ?? 0,
                                          (i) => const Icon(
                                            Icons.star,
                                            size: 16,
                                            color: Colors.amber,
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (review.reviewDTO?.comment != null)
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 8.h,
                                        ),
                                        child: Text(
                                          review.reviewDTO!.comment!,
                                          style: TextStyle(fontSize: 14.sp),
                                        ),
                                      ),

                                    // Restaurant Info
                                    if (restaurant != null)
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            restaurant.name ?? '',
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(height: 4.h),
                                          Text(
                                            "${restaurant.address?.street ?? ''} ${restaurant.address?.houseNumber ?? ''}, ${restaurant.address?.city ?? ''}",
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: Colors.grey[700],
                                            ),
                                          ),
                                          SizedBox(height: 8.h),

                                          // Staggered Grid for restaurant images
                                          if (restaurant.images != null &&
                                              restaurant.images!.isNotEmpty)
                                            StaggeredGrid.count(
                                              crossAxisCount: 3,
                                              mainAxisSpacing: 8.h,
                                              crossAxisSpacing: 8.w,
                                              children: List.generate(
                                                restaurant.images!.length,
                                                (i) {
                                                  int crossAxis =
                                                      (i % 5 == 0) ? 2 : 1;
                                                  int mainAxis =
                                                      (i % 5 == 0) ? 2 : 1;

                                                  return StaggeredGridTile.count(
                                                    crossAxisCellCount:
                                                        crossAxis,
                                                    mainAxisCellCount: mainAxis,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8.r,
                                                          ),
                                                      child: Image.network(
                                                        restaurant.images![i],
                                                        fit: BoxFit.cover,
                                                        errorBuilder:
                                                            (
                                                              context,
                                                              error,
                                                              stackTrace,
                                                            ) => Image.asset(
                                                              "assets/images/placeholder.png",
                                                              fit: BoxFit.cover,
                                                            ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
