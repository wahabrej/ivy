import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/cors/themes/app_colors.dart';
import 'package:provider/provider.dart';
import '../../../cors/routes/routes_name.dart';
import '../../../view_models/preferences_provider.dart';

class CityCountryScreen extends StatefulWidget {
  const CityCountryScreen({super.key});

  @override
  _CityCountryScreenState createState() => _CityCountryScreenState();
}

class _CityCountryScreenState extends State<CityCountryScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch preferences data when the screen is first loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final preferencesProvider = Provider.of<PreferencesProvider>(context, listen: false);
      if (preferencesProvider.getPreferencesList == null && !preferencesProvider.isLoading) {
        preferencesProvider.fetchPreferences().catchError((error) {
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(content: Text('Failed to load preferences: $error')),
          // );
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: SingleChildScrollView(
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
                SizedBox(height: 20.h),
                Consumer<PreferencesProvider>(
                  builder: (context, preferencesProvider, child) {
                    if (preferencesProvider.isLoading) {
                      return CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      );
                    }
                    if (preferencesProvider.hasError) {
                      return Column(
                        children: [
                          Text(
                            "Error loading preferences",
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 18.sp,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          ElevatedButton(
                            onPressed: () {
                              preferencesProvider.fetchPreferences();
                            },
                            child: Text("Retry"),
                          ),
                        ],
                      );
                    }
                    final currentPreference = preferencesProvider.getCurrentPreference;
                    if (currentPreference == null) {
                      return Text(
                        "No preferences found",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.sp,
                        ),
                      );
                    }
                    return Column(
                      children: [
                        Text(
                          textAlign: TextAlign.center,
                          currentPreference.question ?? "No Question",
                          style: TextStyle(
                            color: Color(0xffFFFFFF),
                            fontSize: 18.sp,
                          ),
                        ),
                        SizedBox(height: 30.h),
                        Container(
                          padding: EdgeInsets.all(16.0),
                          width: MediaQuery.of(context).size.width * 0.9,
                          decoration: BoxDecoration(
                            color: Color(0xffDAE4DE),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            children: currentPreference.options!.map((option) {
                              // Check if this option is selected
                              final isSelected = preferencesProvider.getSelectedAnswers[currentPreference.id] == option.id;
                              return GestureDetector(
                                onTap: () {
                                  // Save the selected answer
                                  preferencesProvider.saveSelectedAnswer(
                                    currentPreference.id!,
                                    option.id!,
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(20),
                                          border: Border.all(
                                            color: isSelected ? Colors.green : Colors.transparent,
                                            width: 4,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(20),
                                          child: Image.network(
                                            option.imageUrl != null
                                                ? "http://78.46.212.253:8080${option.imageUrl}"
                                                : "https://picsum.photos/seed/default/200/200.jpg",
                                            width: MediaQuery.of(context).size.width * 0.8,
                                            height: 150,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Container(
                                                width: MediaQuery.of(context).size.width * 0.8,
                                                height: 150,
                                                color: Colors.grey,
                                                child: Icon(Icons.broken_image, size: 50),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 10.h),
                                      Text(
                                        option.label ?? "No Label",
                                        style: TextStyle(
                                          fontSize: 18.sp,
                                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                          color: isSelected ? Colors.green : Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                SizedBox(height: 10.h),
                Consumer<PreferencesProvider>(
                  builder: (context, preferencesProvider, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (preferencesProvider.currentStep > 1) {
                              preferencesProvider.previousPreference();
                            } else {
                              Navigator.pop(context);
                            }
                          },
                          child: Container(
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
                        ),
                        GestureDetector(
                          onTap: () async {
                            // Check if an option is selected for the current question
                            if (preferencesProvider.getSelectedAnswers[preferencesProvider.getCurrentPreference?.id] == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Please select an option"),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            // Check if this is the last question
                            if (preferencesProvider.currentStep >= (preferencesProvider.getPreferencesList?.length ?? 0)) {
                              // Show loading indicator
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (context) => Center(child: CircularProgressIndicator()),
                              );

                              // Save all preferences
                              bool success = await preferencesProvider.savePreferencesAnswers();

                              // Close loading dialog
                              Navigator.pop(context);

                              if (success) {
                                Navigator.pushNamed(context, RouteName.parentScreen);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Failed to save preferences"),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            } else {
                              // Move to the next preference
                              preferencesProvider.nextPreference();
                            }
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
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}