import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/cors/themes/app_colors.dart';
import 'package:provider/provider.dart';

import '../../view_models/parent_screen.dart';

class ParentScreen extends StatefulWidget {
  const ParentScreen({super.key});

  @override
  State<ParentScreen> createState() => _ParentScreenState();
}

class _ParentScreenState extends State<ParentScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<ParentScreenProvider>(
        builder: (context, parentScreenProvider, child) {
          final adjustedIndex = parentScreenProvider.selectedIndex;
          return IndexedStack(
            index: adjustedIndex,
            children: parentScreenProvider.screens,
          );
        },
      ),
      // Custom Bottom Navigation Bar
      bottomNavigationBar: Consumer<ParentScreenProvider>(
        builder: (context, parentScreenProvider, child) {
          return BottomAppBar(
            height: 60.h,
            color: AppColors.primary , // Green background color
            shape: const CircularNotchedRectangle(), // Optional: for a floating action button
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround, // Distribute items evenly
              children: <Widget>[
                // Home Icon
                Expanded(
                  child: InkWell( // Use InkWell for custom tap effect
                    onTap: () => parentScreenProvider.onSelectedIndex(0),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: Icon(
                        Icons.home_filled,
                        size: 28,
                        color: parentScreenProvider.selectedIndex == 0
                            ? Colors.white // Selected color
                            : Colors.white.withOpacity(0.6), // Unselected color
                      ),
                    ),
                  ),
                ),
                // Group Icon
                Expanded(
                  child: InkWell(
                    onTap: () => parentScreenProvider.onSelectedIndex(1),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: Icon(
                        Icons.people_alt,
                        size: 28,
                        color: parentScreenProvider.selectedIndex == 1
                            ? Colors.white
                            : Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ),
                ),
                // Calendar Icon
                Expanded(
                  child: InkWell(
                    onTap: () => parentScreenProvider.onSelectedIndex(2),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: Icon(
                        Icons.calendar_month,
                        size: 28,
                        color: parentScreenProvider.selectedIndex == 2
                            ? Colors.white
                            : Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ),
                ),
                // Person Icon
                Expanded(
                  child: InkWell(
                    onTap: () => parentScreenProvider.onSelectedIndex(3),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: Icon(
                        Icons.person,
                        size: 28,
                        color: parentScreenProvider.selectedIndex == 3
                            ? Colors.white
                            : Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
