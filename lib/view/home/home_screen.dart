import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/cors/routes/routes_name.dart';
import 'package:ivy/cors/themes/app_colors.dart';
import 'package:ivy/view/home/widgets/category_widget.dart';
import 'package:ivy/view/home/widgets/review_card_widget.dart';
import 'package:ivy/view/widget/custom_drawer.dart';
import 'package:ivy/view/widget/custom_app_bar.dart';
import 'package:provider/provider.dart';
import 'package:ivy/models/review_user_model.dart';

// Import review_item with a prefix:
import 'package:ivy/models/review_item/review_item.dart' as review_item_model;

// Import reviews_screen with a prefix:
import '../../view_models/chat_viewmodel.dart';
import '../review_screen/reviews_screen.dart' as review_screen;

import 'package:ivy/view_models/review_user_provider.dart';

import 'mood_board.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: const Color(0xffF9F9F9),
      appBar: CustomAppBar(scaffoldKey: scaffoldKey),
      drawer: const CustomDrawer(),
      body: SafeArea(
        child: Consumer<ReviewUserProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (provider.errorMessage != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      provider.errorMessage!,
                      style: TextStyle(color: Colors.red, fontSize: 16.sp),
                    ),
                    const SizedBox(height: 16),
        
                  ],
                ),
              );
            }
        
        
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 8.h),
                  CategoryWidget(),
                  MoodBoard(),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Provider.of<ChatViewModel>(context, listen: false).clearMessages();
          Navigator.pushNamed(context, RouteName.chatScreen);
          debugPrint('New Chat button pressed');
        },
        backgroundColor: AppColors.primary,
        tooltip: 'New Chat',
        child: Icon(Icons.chat, size: 24.sp, color: Colors.white),
      ),
    );
  }
}
