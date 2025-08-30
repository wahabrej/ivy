import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/cors/constants/api_endpoints.dart';
import 'package:ivy/cors/routes/routes_name.dart';
import 'package:ivy/view_models/feed_story_provider.dart';
import 'package:ivy/view_models/home_screen_provider.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

import '../../cors/themes/app_colors.dart';
import '../../models/feed_story_model.dart';

class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});

  @override
  _ReelsScreenState createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  late List<FeedStoryModel> _tabs = [];
  late VideoPlayerController _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Use didChangeDependencies to watch the HomeScreenProvider
    _tabs = context.watch<HomeScreenProvider>().feedStories;
    _tabController = TabController(length: _tabs.length, vsync: this);

    // Listen to tab changes to update the video feed accordingly
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        // Call this function when tab changes
        _changeFeedStoryByTabIndex(_tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // Dispose the controller when the widget is destroyed
    _tabController.dispose();
    super.dispose();
  }

  // Function to clear the video feed and reset the video player
  void _changeFeedStoryByTabIndex(int index) {
    final reelsProvider = context.read<FeedStoryProvider>();
    final selectedTab = _tabs[index];

    // Clear existing video list
    reelsProvider.clearFeedStoryReels(); // Clear the existing list

    // Reset the Video Player
    _controller.pause(); // Pause the current video if playing
    _controller.seekTo(Duration.zero); // Reset the video to the start

    // Switch the feed stories based on the selected tab
    if (selectedTab.title == "Food") {
      reelsProvider.getFeedStoryReelsByStoryId(selectedTab.id ?? 'food');
    } else if (selectedTab.title == "Event") {
      reelsProvider.getFeedStoryReelsByStoryId(selectedTab.id ?? 'event');
    }
  }

  @override
  Widget build(BuildContext context) {
    final reelsProvider = context.watch<FeedStoryProvider>();
    final _ = context.watch<HomeScreenProvider>();

    // If there are no videos, show a placeholder or an error message
    if (reelsProvider.feedStoriesReels.isEmpty) {
      return Center(
        child: Text(
          "No videos available for the selected tab.",
          style: TextStyle(color: Colors.white, fontSize: 16.sp),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // This will be the main scrollable video content
          PageView.builder(
            scrollDirection: Axis.vertical,
            itemCount: reelsProvider.feedStoriesReels.length,
            itemBuilder: (context, index) {
              debugPrint('Video URL: ${ApiEndpoints.baseUrl}${reelsProvider.feedStoriesReels[index].videoUrl}');
              return VideoPlayerItem(
                videoUrl: '${ApiEndpoints.baseUrl}${reelsProvider.feedStoriesReels[index].videoUrl}',
              );
            },
          ),

          // Top Tab Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: TabBar(
                controller: _tabController,
                isScrollable: true,
                indicatorColor: AppColors.primary,
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorWeight: 3.0,
                labelColor: AppColors.background,
                tabAlignment: TabAlignment.center,
                unselectedLabelColor: AppColors.background.withOpacity(0.7),
                labelStyle: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
                unselectedLabelStyle: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.normal,
                ),
                tabs: _tabs.map((tab) => Tab(text: tab.title)).toList(),
                onTap: (index) {
                  _changeFeedStoryByTabIndex(index); // Update the feed when a tab is tapped
                },
              ),
              centerTitle: true,
            ),
          ),

          // Left Fixed Back Arrow
          Positioned(
            bottom: 20.h,
            left: 20.w,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.arrow_back, color: Colors.white, size: 24.sp),
              ),
            ),
          ),

          // Right Fixed Buttons (Star, Cutlery, New Chat)
          Positioned(
            bottom: 20.h,
            right: 20.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Icon(Icons.restaurant_menu, color: Colors.white, size: 30.sp),
                SizedBox(height: 10.h),
                // Star Button
                Icon(Icons.star_border, color: Colors.white, size: 30.sp),
                SizedBox(height: 10.h),
                // New Chat Button
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 5.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: GestureDetector(
                    onTap: () => Navigator.pushNamed(context, RouteName.chatScreen),
                    child: Text(
                      'new\nchat',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class VideoPlayerItem extends StatefulWidget {
  final String videoUrl;

  const VideoPlayerItem({super.key, required this.videoUrl});

  @override
  _VideoPlayerItemState createState() => _VideoPlayerItemState();
}

class _VideoPlayerItemState extends State<VideoPlayerItem> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.videoUrl);
    _initializeVideoPlayerFuture = _controller.initialize().then((_) {
      _controller.setLooping(true); // Loop the video
      _controller.play(); // Auto play
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // Dispose the controller when the widget is destroyed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return GestureDetector(
            onTap: () {
              setState(() {
                _controller.value.isPlaying
                    ? _controller.pause()
                    : _controller.play();
              });
            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _controller.value.size.width,
                      height: _controller.value.size.height,
                      child: VideoPlayer(_controller),
                    ),
                  ),
                ),
                // Play/Pause button overlay
                if (!_controller.value.isPlaying)
                  Icon(
                    Icons.play_arrow,
                    color: Colors.white.withOpacity(0.7),
                    size: 80.sp,
                  ),
              ],
            ),
          );
        } else {
          return Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          );
        }
      },
    );
  }
}
