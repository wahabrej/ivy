import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/cors/themes/app_colors.dart';

import '../../../cors/routes/routes_name.dart';

class PartyOrDateScreen extends StatelessWidget {
  const PartyOrDateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0), // Padding around the content
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.asset(
                  'assets/images/ivy_logo_green.png',
                  height: 90.h,
                ),
              ),
              SizedBox(
                height: 20.h,
              ), // Adjust spacing between the title and question
              Text(
                textAlign: TextAlign.center,
                "Wo siest du dich eher?\n(Wähle aus)",
                style: TextStyle(
                  color: Color(0xffFFFFFF),
                  fontSize: 18.sp, // Adjust the font size for the question text
                ),
              ),
              SizedBox(height: 30.h), // Adjust spacing before the options
              Container(
                padding: EdgeInsets.all(16.0),
                width: MediaQuery.of(context).size.width * 0.9,
                decoration: BoxDecoration(
                  color: Color(0xffDAE4DE),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    // City Life Option
                    GestureDetector(
                      onTap: () {
                        // Handle City Life option tap
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(
                                20,
                              ), // Set border radius here
                              child: Image.asset(
                                "assets/images/party_night.png",
                                width: MediaQuery.of(context).size.width * 0.8,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              "Party Night",
                              style: TextStyle(fontSize: 18.sp),
                            ),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Handle Country Side option tap
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(
                                20,
                              ), // Set border radius here
                              child: Image.asset(
                                "assets/images/date_night.png",
                                width: MediaQuery.of(context).size.width * 0.8,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              "Date Night",
                              style: TextStyle(fontSize: 18.sp),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Icon(Icons.arrow_back, color: Color(0xffFFFFFF)),
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, RouteName.firstOrSlowFoodScreen);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Icon(
                          Icons.arrow_forward,
                          color: Color(0xffFFFFFF),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
