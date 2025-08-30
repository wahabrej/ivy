import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/cors/routes/routes_name.dart';
import 'package:ivy/cors/themes/app_colors.dart';

import '../friends_screen/screens/friends_screen.dart';
import '../widget/custom_app_bar.dart';
import '../widget/custom_drawer.dart';

class VotingRestaurantScreen extends StatelessWidget {
  const VotingRestaurantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: const Color(0xffF9F9F9),
      appBar: CustomAppBar(scaffoldKey: scaffoldKey,),
      drawer: const CustomDrawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20.h),
              Text(
                'Voting',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                '(Wahle max. 3 Resturents aus)',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20.h),
              _buildRestaurantCard(
                context,
                restaurantName: 'Taco Haven',
                imagePath: 'assets/images/fast_food.png',
                voteCount: 15,
                maxVotes: 20,
              ),
              SizedBox(height: 15.h),
              _buildRestaurantCard(
                context,
                restaurantName: 'Sushi Spot',
                imagePath: 'assets/images/slow_food.png',
                voteCount: 10,
                maxVotes: 20,
              ),
              SizedBox(height: 15.h),
              _buildRestaurantCard(
                context,
                restaurantName: 'Pizza Palace',
                imagePath: 'assets/images/slow_food.png',
                voteCount: 8,
                maxVotes: 20,
              ),
              SizedBox(height: 30.h),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Votes Submitted!')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF9F3EB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 30.w,
                      vertical: 12.h,
                    ),
                  ),
                  child: Text(
                    '   Uhrzeit\nauswahlen',
                    style: TextStyle(fontSize: 16.sp, color: Colors.black87),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRestaurantCard(
    BuildContext context, {
    required String restaurantName,
    required String imagePath,
    required int voteCount,
    required int maxVotes,
  }) {
    double votePercentage =
        maxVotes > 0 ? voteCount / maxVotes : 0.0; // Avoid division by zero

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, RouteName.votingScreen);
      },
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: const Color(0xffF9F3EB),
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2.r,
              blurRadius: 5.r,
              offset: Offset(0.w, 3.h),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: Image.asset(
                imagePath,
                height: 80.h,
                width: 80.w,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.error, color: Colors.red);
                },
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    restaurantName,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          minHeight: 17,
                          borderRadius: BorderRadius.circular(5.r),
                          value: votePercentage,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.primary,
                          ),
                          backgroundColor: const Color(0xffE0E0E0),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        '$voteCount',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
