import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../cors/themes/app_colors.dart'; // Adjust this import path to where your AppColors class is located

class VotingScreen extends StatelessWidget {

  const VotingScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background, // Using background color from AppColors
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        // You might want to add a back button or other app bar elements here
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Voting',
              style: TextStyle(
                fontFamily: 'PlayfairDisplay', // Or another elegant serif font
                fontSize: 34.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textColor, // Using textColor from AppColors
              ),
            ),
            SizedBox(height: 5.h),
            Text(
              '(Wähle die Uhrzeit Optionen aus)',
              style: TextStyle(
                fontSize: 16.sp,
                color: AppColors.textColor.withOpacity(0.7), // Slightly muted for subtitle
              ),
            ),
            SizedBox(height: 40.h),
            _buildTimeOptionCard(context, 'Freitag, 13.06', '19:30 Uhr'),
            SizedBox(height: 20.h),
            _buildTimeOptionCard(context, 'Samstag, 14.06', '17:00 Uhr'),
            SizedBox(height: 20.h),
            _buildTimeOptionCard(context, 'Samstag, 14.06', '19:30 Uhr'),
            Spacer(), // Pushes the next button to the bottom
            _buildAddFriendsButton(context),
            SizedBox(height: 40.h), // Bottom padding for the button
          ],
        ),
      ),
    );
  }

  Widget _buildTimeOptionCard(BuildContext context, String date, String time) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      decoration: BoxDecoration(
        color: AppColors.cardBackground, // Using cardBackground color from AppColors
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                date,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textColor, // Using textColor
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                time,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textColor, // Using textColor
                ),
              ),
            ],
          ),
          Icon(
            Icons.edit,
            color: AppColors.textColor.withOpacity(0.7), // Muted icon color
            size: 24.sp,
          ),
        ],
      ),
    );
  }

  Widget _buildAddFriendsButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Handle add friends button tap
        print('Add Friends button tapped!');
      },
      child: Container(
        width: 200.w, // Adjust width as needed
        padding: EdgeInsets.symmetric(vertical: 18.h),
        decoration: BoxDecoration(
          color: AppColors.cardBackground, // Using cardBackground color for the button
          borderRadius: BorderRadius.circular(25.r),
        ),
        child: Center(
          child: Text(
            'Freunde hinzufügen',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textColor, // Using textColor
            ),
          ),
        ),
      ),
    );
  }
}