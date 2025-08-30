import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:ivy/view_models/mood_board_screen_provider.dart';

class MoodBoardDetailScreen extends StatelessWidget {
  final int? moodBoardId;

  const MoodBoardDetailScreen({super.key, this.moodBoardId = 1});

  @override
  Widget build(BuildContext context) {
    if (moodBoardId == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Mood Board Details')),
        body: const Center(child: Text('Error: No mood board ID provided')),
      );
    }
    if (moodBoardId! < 0) {
      return Scaffold(
        appBar: AppBar(title: const Text('Mood Board Details')),
        body: const Center(child: Text('Error: Invalid mood board ID')),
      );
    }

    final provider = Provider.of<MoodBoardScreenProvider>(
      context,
      listen: false,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.getMoodBoardById(moodBoardId!);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mood Board Details'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        builder: (context, child) {
          return Consumer<MoodBoardScreenProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (provider.error != null) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        provider.error!,
                        style: TextStyle(color: Colors.red, fontSize: 16.sp),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 16.h),
                      ElevatedButton(
                        onPressed:
                            () => provider.getMoodBoardById(moodBoardId!),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }
              final moodBoard = provider.moodBoardDetail;
              if (moodBoard == null) {
                return const Center(
                  child: Text('No mood board data available'),
                );
              }

              // Generate HTML content (your function here)
              String generateHtmlContent() {
                StringBuffer html = StringBuffer();
                html.write('''
                  <style>
                    body { font-family: Arial; line-height: 1.5; }
                    .section-title { font-size: 20px; font-weight: bold; margin: 16px 0 8px 0; color: #333; }
                    .card { border: 1px solid #ddd; border-radius: 8px; padding: 12px; margin-bottom: 12px; background-color: #fff; }
                    .item-title { font-size: 18px; font-weight: 500; color: #222; }
                    .item-subtitle { font-size: 14px; color: #666; }
                    .detail { font-size: 14px; margin: 8px 0; }
                    img { max-width: 100%; height: auto; border-radius: 4px; }
                    .divider { border-top: 1px solid #ddd; margin: 16px 0; }
                  </style>
                ''');

                if (moodBoard.events?.isNotEmpty ?? false) {
                  html.write('<div class="section-title">Events</div>');
                  for (var event in moodBoard.events!) {
                    html.write('''
                      <div class="card">
                        <div class="item-title">${event.event?.title ?? 'Unnamed Event'}</div>
                        <div class="item-subtitle">${event.event?.shortDescription ?? 'No description'}</div>
                        <div class="detail">
                          <strong>Client:</strong> ${event.event?.clientName ?? 'N/A'}<br>
                        </div>
                      </div>
                    ''');
                  }
                }
                return html.toString();
              }

              return ListView(
                padding: EdgeInsets.all(16.w),
                children: [
                  Html(
                    data: generateHtmlContent(),
                    style: {
                      "body": Style(
                        fontSize: FontSize(14.sp),
                        color: Colors.black87,
                      ),
                    },
                    onLinkTap: (url, _, __) {
                      debugPrint('Tapped link: $url');
                    },
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
