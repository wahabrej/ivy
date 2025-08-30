import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/cors/constants/api_endpoints.dart';
import 'package:ivy/cors/themes/app_colors.dart';
import 'package:provider/provider.dart';

import '../../../cors/routes/routes_name.dart';
import '../../../view_models/interest_viewmodel.dart';

class InterestingScreen extends StatelessWidget {
  const InterestingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0), // Padding around the content
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Back button
                SizedBox(height: 20.h), // Spacing between back button and title
                // Title
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset(
                    'assets/images/ivy_logo_green.png',
                    height: 90.h,
                  ),
                ),
                SizedBox(height: 20.h),
                // Question text
                Text(
                  textAlign: TextAlign.center,
                  "Für was interessierst du dich?",
                  style: TextStyle(
                    color: Color(0xffFFFFFF),
                    fontSize: 18.sp, // Adjust the font size for the question text
                  ),
                ),
                SizedBox(height: 30.h), // Spacing between question and images

                // Use a Consumer to listen for changes in ViewModel
                Consumer<InterestViewModel>(
                  builder: (context, viewModel, child) {
                    if (viewModel.isLoading) {
                      return Center(child: CircularProgressIndicator());
                    }

                    if (viewModel.errorMessage != null) {
                      return Center(child: Text(viewModel.errorMessage!));
                    }

                    return Container(
                      width: double.infinity, // Make sure it takes full width
                      padding: EdgeInsets.all(10.w), // Dynamic padding
                      decoration: BoxDecoration(
                        color: Color(0xffDAE4DE),
                        borderRadius: BorderRadius.circular(20.r), // Dynamic radius
                      ),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10.w, // Dynamic spacing
                          mainAxisSpacing: 10.h, // Dynamic spacing
                        ),
                        itemCount: viewModel.interests.length,
                        itemBuilder: (context, index) {
                          final interest = viewModel.interests[index];
                          debugPrint("Interest image URL: ${interest.imageUrl}");
                          return _buildImageCard(
                            interest.imageUrl ?? "",
                            interest.name ?? "",
                          );
                        },
                      ),
                    );
                  },
                ),
                SizedBox(height: 10.h), // Spacing before the button
                // Save Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween, // Spreads children across the row
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context); // Handle back navigation
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(color: Colors.white, width: 1.0),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.arrow_back,
                            color: Color(0xFFFFFFFF), // Fixed hex color format
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.center,
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 50.h, // Dynamic height for button
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, RouteName.parentScreen);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xffF9F3EB),
                              padding: EdgeInsets.symmetric(vertical: 15.h),
                            ),
                            child: Text(
                              'Speichern',
                              style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 18.sp, // Dynamic font size
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Add an empty Container to balance the Row for centering the button
                    Container(
                      width: 40.w, // Adjust width to match the back arrow's approximate size
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper function to build image cards
  Widget _buildImageCard(String imagePath, String label) {
    // Remove the "static/" part from the image path
    String imageUrl = "${ApiEndpoints.baseUrl}/${imagePath.replaceFirst('static/', '')}";

    debugPrint("Interest image URL: $imageUrl");

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20.r), // Dynamic radius
          child: Image.network(
            imageUrl,
            width: 120.w,
            height: 120.h,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 10.h),
        Text(
          label,
          style: TextStyle(color: Colors.black, fontSize: 16.sp),
          overflow: TextOverflow.ellipsis, // Prevents multiline text
          maxLines: 1, // Ensures single line text
        ),
      ],
    );
  }
}
